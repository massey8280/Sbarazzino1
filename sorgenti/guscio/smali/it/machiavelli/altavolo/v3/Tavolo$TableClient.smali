.class final Lit/machiavelli/altavolo/v3/Tavolo$TableClient;
.super Landroid/webkit/WebViewClient;
.source "Tavolo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lit/machiavelli/altavolo/v3/Tavolo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TableClient"
.end annotation


# instance fields
.field final synthetic this$0:Lit/machiavelli/altavolo/v3/Tavolo;


# direct methods
.method private constructor <init>(Lit/machiavelli/altavolo/v3/Tavolo;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lit/machiavelli/altavolo/v3/Tavolo;Lit/machiavelli/altavolo/v3/Tavolo$TableClient;)V
    .locals 0

    .line 96
    invoke-direct {p0, p1}, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;-><init>(Lit/machiavelli/altavolo/v3/Tavolo;)V

    return-void
.end method

.method private deny()Landroid/webkit/WebResourceResponse;
    .locals 8

    .line 134
    new-instance v7, Landroid/webkit/WebResourceResponse;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v5

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "utf-8"

    const/16 v3, 0x194

    const-string v4, "Not found"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v7
.end method


# virtual methods
.method synthetic lambda$1$it-machiavelli-altavolo-v3-Tavolo$TableClient(Landroid/view/View;)V
    .locals 0

    .line 111
    iget-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-static {p1}, Lit/machiavelli/altavolo/v3/Tavolo;->access$5(Lit/machiavelli/altavolo/v3/Tavolo;)V

    return-void
.end method

.method synthetic lambda$2$it-machiavelli-altavolo-v3-Tavolo$TableClient(Landroid/widget/Button;Landroid/view/View;)V
    .locals 3

    .line 116
    :try_start_0
    iget-object p2, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://machiavelli-al-tavolo.massey8280.chatgpt.site"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p2, v0}, Lit/machiavelli/altavolo/v3/Tavolo;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p2, 0x0

    .line 117
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 2

    .line 98
    iget-object p2, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-static {p2}, Lit/machiavelli/altavolo/v3/Tavolo;->access$0(Lit/machiavelli/altavolo/v3/Tavolo;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 99
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    .line 100
    iget-object p2, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-static {p2}, Lit/machiavelli/altavolo/v3/Tavolo;->access$1(Lit/machiavelli/altavolo/v3/Tavolo;)Landroid/webkit/WebView;

    move-result-object p2

    const/4 v0, 0x1

    if-eq p1, p2, :cond_0

    return v0

    .line 101
    :cond_0
    iget-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lit/machiavelli/altavolo/v3/Tavolo;->access$2(Lit/machiavelli/altavolo/v3/Tavolo;Landroid/webkit/WebView;)V

    .line 102
    iget-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-static {p1}, Lit/machiavelli/altavolo/v3/Tavolo;->access$3(Lit/machiavelli/altavolo/v3/Tavolo;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 103
    iget-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-static {p1, v0}, Lit/machiavelli/altavolo/v3/Tavolo;->access$4(Lit/machiavelli/altavolo/v3/Tavolo;Z)V

    .line 104
    iget-object p1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-static {p1}, Lit/machiavelli/altavolo/v3/Tavolo;->access$0(Lit/machiavelli/altavolo/v3/Tavolo;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object p2, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    new-instance v1, Lit/machiavelli/altavolo/v3/Tavolo$TableClient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lit/machiavelli/altavolo/v3/Tavolo$TableClient$$ExternalSyntheticLambda0;-><init>(Lit/machiavelli/altavolo/v3/Tavolo;)V

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 106
    :cond_1
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 p2, 0x11

    .line 107
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 108
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    new-instance p2, Landroid/widget/Button;

    iget-object v1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-direct {p2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 110
    const-string v1, "Riapri il gioco"

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 111
    new-instance v1, Lit/machiavelli/altavolo/v3/Tavolo$TableClient$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lit/machiavelli/altavolo/v3/Tavolo$TableClient$$ExternalSyntheticLambda1;-><init>(Lit/machiavelli/altavolo/v3/Tavolo$TableClient;)V

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    new-instance p2, Landroid/widget/Button;

    iget-object v1, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-direct {p2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 114
    const-string v1, "Apri nel browser"

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 115
    new-instance v1, Lit/machiavelli/altavolo/v3/Tavolo$TableClient$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2}, Lit/machiavelli/altavolo/v3/Tavolo$TableClient$$ExternalSyntheticLambda2;-><init>(Lit/machiavelli/altavolo/v3/Tavolo$TableClient;Landroid/widget/Button;)V

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    iget-object p2, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-static {p2}, Lit/machiavelli/altavolo/v3/Tavolo;->access$0(Lit/machiavelli/altavolo/v3/Tavolo;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :goto_0
    return v0
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 10

    .line 137
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 139
    const-string v0, "https://machiavelli-al-tavolo.massey8280.chatgpt.site/api/tavolo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "POST"

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v1

    .line 140
    :cond_0
    const-string v0, "https://machiavelli-al-tavolo.massey8280.chatgpt.site/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "GET"

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto/16 :goto_3

    .line 141
    :cond_1
    const-string p2, "https://machiavelli-al-tavolo.massey8280.chatgpt.site/gioco-android"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string v0, "index.html"

    if-eqz p2, :cond_2

    move-object p1, v0

    goto :goto_0

    :cond_2
    const/16 p2, 0x36

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 143
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const-string v2, "app.js"

    sparse-switch p2, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string p2, "fonts/DMSans_400Regular.woff"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    goto/16 :goto_2

    :sswitch_1
    const-string p2, "fonts/CormorantGaramond_700Bold.woff"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    goto/16 :goto_2

    :sswitch_2
    const-string p2, "invito.svg"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto/16 :goto_2

    :sswitch_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto/16 :goto_2

    .line 144
    :cond_3
    const-string p2, "text/html"

    goto :goto_1

    .line 143
    :sswitch_4
    const-string p2, "favicon.svg"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto/16 :goto_2

    .line 148
    :cond_4
    const-string p2, "image/svg+xml"

    goto :goto_1

    .line 143
    :sswitch_5
    const-string p2, "felt.png"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_2

    .line 149
    :cond_5
    const-string p2, "image/png"

    goto :goto_1

    .line 143
    :sswitch_6
    const-string p2, "app.css"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    goto :goto_2

    .line 146
    :cond_6
    const-string p2, "text/css"

    goto :goto_1

    .line 143
    :sswitch_7
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_2

    .line 145
    :cond_7
    const-string p2, "application/javascript"

    goto :goto_1

    .line 143
    :sswitch_8
    const-string p2, "fonts/DMSans_700Bold.woff"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    goto :goto_2

    .line 152
    :cond_8
    const-string p2, "font/woff"

    :goto_1
    move-object v4, p2

    .line 156
    :try_start_0
    iget-object p2, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    invoke-virtual {p2}, Lit/machiavelli/altavolo/v3/Tavolo;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v9

    .line 157
    new-instance p2, Landroid/webkit/WebResourceResponse;

    const-string v0, "text/"

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    :cond_9
    const-string v1, "utf-8"

    :cond_a
    move-object v5, v1

    const-string v7, "OK"

    .line 158
    const-string p1, "Cache-Control"

    const-string v0, "no-store"

    invoke-static {p1, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    const/16 v6, 0xc8

    move-object v3, p2

    .line 157
    invoke-direct/range {v3 .. v9}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    .line 159
    :catch_0
    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->deny()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 153
    :goto_2
    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->deny()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 140
    :cond_b
    :goto_3
    nop

    nop

    nop

    const/4 p1, 0x0

    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x721db53e -> :sswitch_8
        -0x541bffca -> :sswitch_7
        -0x2f64134a -> :sswitch_6
        0x151e642 -> :sswitch_5
        0xe713f8a -> :sswitch_4
        0x29d0cb47 -> :sswitch_3
        0x47e51509 -> :sswitch_2
        0x6646d4f6 -> :sswitch_1
        0x7f617ee6 -> :sswitch_0
    .end sparse-switch
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 2

    .line 125
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 126
    const-string v0, "machiavelli://invita"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->hasGesture()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 127
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "text/plain"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 128
    const-string v0, "android.intent.extra.TEXT"

    const-string v1, "Giochiamo a Machiavelli? Apri https://machiavelli-al-tavolo.massey8280.chatgpt.site/#entra e inserisci il codice che ti passo a parte."

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 129
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Tavolo$TableClient;->this$0:Lit/machiavelli/altavolo/v3/Tavolo;

    const-string v1, "Condividi il link"

    invoke-static {p2, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {v0, p2}, Lit/machiavelli/altavolo/v3/Tavolo;->startActivity(Landroid/content/Intent;)V

    .line 131
    :cond_0
    const-string p2, "https://machiavelli-al-tavolo.massey8280.chatgpt.site/gioco-android"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
