.class public final Lit/machiavelli/altavolo/v3/Tavolo;
.super Landroid/app/Activity;
.source "Tavolo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lit/machiavelli/altavolo/v3/Tavolo$TableClient;
    }
.end annotation


# static fields
.field private static final FELT:I = -0xf3dfc3

.field private static final SITE:Ljava/lang/String; = "https://machiavelli-al-tavolo.massey8280.chatgpt.site"

.field private static final START:Ljava/lang/String; = "https://machiavelli-al-tavolo.massey8280.chatgpt.site/gioco-android"


# instance fields
.field private game:Landroid/webkit/WebView;

.field private voce:Lit/machiavelli/altavolo/v3/Voce;

.field private restarted:Z

.field private root:Landroid/widget/FrameLayout;


# direct methods
.method public static synthetic $r8$lambda$ZISCD5GKhQhFIu6aF1BDoIPBw68(Lit/machiavelli/altavolo/v3/Tavolo;)V
    .locals 0

    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->goBack()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lit/machiavelli/altavolo/v3/Tavolo;)Landroid/widget/FrameLayout;
    .locals 0

    .line 35
    iget-object p0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->root:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1(Lit/machiavelli/altavolo/v3/Tavolo;)Landroid/webkit/WebView;
    .locals 0

    .line 34
    iget-object p0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$2(Lit/machiavelli/altavolo/v3/Tavolo;Landroid/webkit/WebView;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    return-void
.end method

.method static synthetic access$3(Lit/machiavelli/altavolo/v3/Tavolo;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->restarted:Z

    return p0
.end method

.method static synthetic access$4(Lit/machiavelli/altavolo/v3/Tavolo;Z)V
    .locals 0

    .line 36
    iput-boolean p1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->restarted:Z

    return-void
.end method

.method static synthetic access$5(Lit/machiavelli/altavolo/v3/Tavolo;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->loadGame()V

    return-void
.end method

.method private goBack()V
    .locals 3

    .line 80
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lit/machiavelli/altavolo/v3/Tavolo;->moveTaskToBack(Z)Z

    return-void

    .line 81
    :cond_0
    new-instance v1, Lit/machiavelli/altavolo/v3/Tavolo$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lit/machiavelli/altavolo/v3/Tavolo$$ExternalSyntheticLambda1;-><init>(Lit/machiavelli/altavolo/v3/Tavolo;)V

    const-string v2, "(function(){if(document.querySelector(\'.welcome\')&&!document.querySelector(\'dialog[open]\'))return false;window.dispatchEvent(new Event(\'androidback\'));return true})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method static synthetic lambda$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    .line 46
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 47
    iget v0, p1, Landroid/graphics/Insets;->left:I

    iget v1, p1, Landroid/graphics/Insets;->top:I

    iget v2, p1, Landroid/graphics/Insets;->right:I

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 48
    sget-object p0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p0
.end method

.method private loadGame()V
    .locals 4

    .line 57
    invoke-virtual {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 59
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    const v1, -0xe2eef5

    .line 60
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 61
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x0

    .line 62
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 63
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    const/4 v2, 0x1

    .line 64
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 65
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 66
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 67
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    .line 68
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 69
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    new-instance v1, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;-><init>(Lit/machiavelli/altavolo/v3/Tavolo;Lit/machiavelli/altavolo/v3/Tavolo$TableClient;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 70
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    new-instance v1, Lit/machiavelli/altavolo/v3/Voce;

    invoke-direct {v1, p0}, Lit/machiavelli/altavolo/v3/Voce;-><init>(Lit/machiavelli/altavolo/v3/Tavolo;)V

    iput-object v1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->voce:Lit/machiavelli/altavolo/v3/Voce;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 71
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    const-string v1, "https://machiavelli-al-tavolo.massey8280.chatgpt.site/gioco-android"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private registerBack()V
    .locals 3

    .line 77
    invoke-virtual {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    new-instance v1, Lit/machiavelli/altavolo/v3/Tavolo$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lit/machiavelli/altavolo/v3/Tavolo$$ExternalSyntheticLambda2;-><init>(Lit/machiavelli/altavolo/v3/Tavolo;)V

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$2$it-machiavelli-altavolo-v3-Tavolo(Ljava/lang/String;)V
    .locals 1

    .line 82
    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lit/machiavelli/altavolo/v3/Tavolo;->moveTaskToBack(Z)Z

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 85
    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->goBack()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 40
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 41
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->root:Landroid/widget/FrameLayout;

    const v0, -0xe2eef5

    .line 42
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 43
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_0

    .line 44
    invoke-virtual {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 45
    iget-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->root:Landroid/widget/FrameLayout;

    new-instance v0, Lit/machiavelli/altavolo/v3/Tavolo$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lit/machiavelli/altavolo/v3/Tavolo$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 51
    :cond_0
    iget-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lit/machiavelli/altavolo/v3/Tavolo;->setContentView(Landroid/view/View;)V

    .line 52
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_1

    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->registerBack()V

    .line 53
    :cond_1
    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Tavolo;->loadGame()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 89
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 91
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    .line 93
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 86
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 87
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->game:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo;->voce:Lit/machiavelli/altavolo/v3/Voce;

    if-eqz v0, :fine

    invoke-virtual {v0, p1}, Lit/machiavelli/altavolo/v3/Voce;->risposta(I)V

    :fine
    return-void
.end method
