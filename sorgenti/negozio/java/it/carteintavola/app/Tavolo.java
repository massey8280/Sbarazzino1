package it.carteintavola.app;

import android.annotation.SuppressLint;
import android.Manifest;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Insets;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.webkit.JavascriptInterface;
import android.webkit.PermissionRequest;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.window.OnBackInvokedDispatcher;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/** L'app: una finestra sola che mostra il gioco contenuto negli assets. Dalla rete passa soltanto il collegamento delle partite online. */
public final class Tavolo extends Activity {
    static final String CASA = "https://appassets.androidplatform.net/";
    static final int LEGNO = 0xFF1D110B;
    /** Vero se il gioco ha usato il tasto indietro (ha chiuso una finestra o cambiato pagina), falso se siamo sulla schermata iniziale. */
    static final String INDIETRO = "(function(){if(!window.__sbz||(document.querySelector('.welcome')&&!document.querySelector('dialog[open]')))return false;"
            + "window.dispatchEvent(new Event('androidback'));return true})()";
    private static final Map<String, String> TIPI = new HashMap<>();
    static {
        TIPI.put("html", "text/html");
        TIPI.put("js", "text/javascript");
        TIPI.put("css", "text/css");
        TIPI.put("svg", "image/svg+xml");
        TIPI.put("woff", "font/woff");
    }

    static final int MICROFONO = 7;

    FrameLayout base;
    WebView web;
    PermissionRequest attesa;

    @Override
    protected void onCreate(Bundle stato) {
        super.onCreate(stato);
        base = new FrameLayout(this);
        base.setBackgroundColor(LEGNO);
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            base.setOnApplyWindowInsetsListener((v, in) -> {
                Insets m = in.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout() | WindowInsets.Type.ime());
                v.setPadding(m.left, m.top, m.right, m.bottom);
                return WindowInsets.CONSUMED;
            });
        }
        if (Build.VERSION.SDK_INT < 35) {
            getWindow().setStatusBarColor(LEGNO);
            getWindow().setNavigationBarColor(LEGNO);
        }
        setContentView(base);
        apri();
        if (Build.VERSION.SDK_INT >= 33) {
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_DEFAULT, this::indietro);
        }
    }

    @SuppressLint({"SetJavaScriptEnabled", "AddJavascriptInterface"})
    private void apri() {
        web = new WebView(this);
        web.setBackgroundColor(LEGNO);
        web.setOverScrollMode(View.OVER_SCROLL_NEVER);
        web.setVerticalScrollBarEnabled(false);
        web.setHorizontalScrollBarEnabled(false);
        /* tenere premuta una carta è un gesto del gioco: il menu di Android serve solo nei campi di testo */
        web.setOnLongClickListener(v -> ((WebView) v).getHitTestResult().getType() != WebView.HitTestResult.EDIT_TEXT_TYPE);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(false);
        s.setGeolocationEnabled(false);
        s.setSupportZoom(false);
        s.setTextZoom(100);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        web.addJavascriptInterface(new Ponte(), "CIT_APP");
        web.setWebViewClient(new Cliente());
        web.setWebChromeClient(new Microfono());
        base.addView(web, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        web.loadUrl(CASA + "index.html");
    }

    private void indietro() {
        if (web == null) {
            moveTaskToBack(true);
            return;
        }
        web.evaluateJavascript(INDIETRO, r -> {
            if (!"true".equals(r)) moveTaskToBack(true);
        });
    }

    @Override
    @SuppressWarnings("deprecation")
    @SuppressLint("GestureBackNavigation")
    public void onBackPressed() {   /* fino ad Android 12 */
        indietro();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (web != null) web.onPause();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (web != null) web.onResume();
    }

    @Override
    protected void onDestroy() {
        chiudi();
        super.onDestroy();
    }

    private void chiudi() {
        if (web == null) return;
        WebView w = web;
        web = null;
        base.removeView(w);
        w.destroy();
    }

    void fuori(Uri u) {
        if (!"https".equals(u.getScheme()) && !"mailto".equals(u.getScheme())) return;
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, u));
        } catch (ActivityNotFoundException e) {
            /* nessun browser: non succede niente */
        }
    }

    boolean haMicrofono() {
        return checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED;
    }

    @Override
    public void onRequestPermissionsResult(int codice, String[] permessi, int[] esiti) {
        super.onRequestPermissionsResult(codice, permessi, esiti);
        if (codice != MICROFONO || attesa == null) return;
        PermissionRequest r = attesa;
        attesa = null;
        if (haMicrofono()) r.grant(new String[]{PermissionRequest.RESOURCE_AUDIO_CAPTURE}); else r.deny();
    }

    /** Premi e parla e messaggi vocali: il gioco può avere il solo microfono, e solo dopo che Android l'ha chiesto a chi gioca. */
    final class Microfono extends WebChromeClient {
        @Override
        public void onPermissionRequest(PermissionRequest r) {
            String[] cosa = r.getResources();
            Uri da = r.getOrigin();
            boolean nostro = da != null && "https".equals(da.getScheme()) && Uri.parse(CASA).getHost().equals(da.getHost());
            if (!nostro || cosa.length != 1 || !PermissionRequest.RESOURCE_AUDIO_CAPTURE.equals(cosa[0]) || attesa != null) {
                r.deny();
            } else if (haMicrofono()) {
                r.grant(cosa);
            } else {
                attesa = r;
                requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, MICROFONO);
            }
        }

        @Override
        public void onPermissionRequestCanceled(PermissionRequest r) {
            if (attesa == r) attesa = null;
        }
    }

    /** L'unica cosa che la pagina può chiedere ad Android: mandare l'invito con WhatsApp, SMS o altro. */
    final class Ponte {
        @JavascriptInterface
        public void condividi(String testo) {
            if (testo == null || testo.length() > 600) return;
            runOnUiThread(() -> {
                Intent i = new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, testo);
                try {
                    startActivity(Intent.createChooser(i, null));
                } catch (ActivityNotFoundException e) {
                    /* niente con cui condividere */
                }
            });
        }
    }

    /** I file arrivano solo dagli assets; ogni altro indirizzo web è chiuso. */
    final class Cliente extends WebViewClient {
        @Override
        public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest r) {
            String u = r.getUrl().buildUpon().clearQuery().fragment(null).build().toString();
            if (u.startsWith(CASA)) {
                String f = u.substring(CASA.length());
                String t = TIPI.get(f.substring(f.lastIndexOf('.') + 1));
                if (t != null && f.matches("[A-Za-z0-9_./]+") && !f.contains("..")) {
                    try {
                        WebResourceResponse x = new WebResourceResponse(t, t.startsWith("font") ? null : "utf-8", getAssets().open(f));
                        x.setResponseHeaders(Collections.singletonMap("Cache-Control", "no-store"));
                        return x;
                    } catch (IOException e) {
                        /* file che non c'è */
                    }
                }
            }
            return new WebResourceResponse("text/plain", "utf-8", 404, "Non trovato", Collections.<String, String>emptyMap(), new ByteArrayInputStream(new byte[0]));
        }

        @Override
        public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
            if (r.getUrl().toString().startsWith(CASA)) return false;
            if (r.isForMainFrame()) fuori(r.getUrl());
            return true;
        }

        @Override
        public boolean onRenderProcessGone(WebView v, RenderProcessGoneDetail d) {   /* Android ha tolto memoria alla pagina: la riapro, la partita è salvata */
            if (v == web) {
                chiudi();
                if (!isFinishing() && !isDestroyed()) apri();
            }
            return true;
        }
    }
}
