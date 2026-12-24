.class public final Lit/machiavelli/altavolo/v3/Voce;
.super Landroid/webkit/WebChromeClient;
.source "Voce.java"

# Premi e parla: concede alla pagina del gioco il solo microfono, dopo averlo chiesto ad Android.

.field private final tavolo:Lit/machiavelli/altavolo/v3/Tavolo;

.field private attesa:Landroid/webkit/PermissionRequest;


.method public constructor <init>(Lit/machiavelli/altavolo/v3/Tavolo;)V
    .locals 0

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    iput-object p1, p0, Lit/machiavelli/altavolo/v3/Voce;->tavolo:Lit/machiavelli/altavolo/v3/Tavolo;

    return-void
.end method

# vero se Android ha dato il microfono all'app
.method private permesso()Z
    .locals 2

    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Voce;->tavolo:Lit/machiavelli/altavolo/v3/Tavolo;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Lit/machiavelli/altavolo/v3/Tavolo;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :no

    const/4 v0, 0x1

    return v0

    :no
    const/4 v0, 0x0

    return v0
.end method

.method private static concedi(Landroid/webkit/PermissionRequest;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.webkit.resource.AUDIO_CAPTURE"

    aput-object v2, v0, v1

    invoke-virtual {p0, v0}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    return-void
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 4

    # solo la pagina del gioco
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getOrigin()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "https"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :nega

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v1, "machiavelli-al-tavolo.massey8280.chatgpt.site"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :nega

    # e solo il microfono, da solo
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    if-ne v1, v2, :nega

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v3, "android.webkit.resource.AUDIO_CAPTURE"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :nega

    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Voce;->permesso()Z

    move-result v0

    if-eqz v0, :chiedi

    invoke-static {p1}, Lit/machiavelli/altavolo/v3/Voce;->concedi(Landroid/webkit/PermissionRequest;)V

    return-void

    :chiedi
    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Voce;->attesa:Landroid/webkit/PermissionRequest;

    if-nez v0, :nega

    iput-object p1, p0, Lit/machiavelli/altavolo/v3/Voce;->attesa:Landroid/webkit/PermissionRequest;

    new-array v0, v2, [Ljava/lang/String;

    const-string v3, "android.permission.RECORD_AUDIO"

    aput-object v3, v0, v1

    iget-object v1, p0, Lit/machiavelli/altavolo/v3/Voce;->tavolo:Lit/machiavelli/altavolo/v3/Tavolo;

    const/4 v2, 0x7

    invoke-virtual {v1, v0, v2}, Lit/machiavelli/altavolo/v3/Tavolo;->requestPermissions([Ljava/lang/String;I)V

    return-void

    :nega
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    return-void
.end method

.method public onPermissionRequestCanceled(Landroid/webkit/PermissionRequest;)V
    .locals 1

    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Voce;->attesa:Landroid/webkit/PermissionRequest;

    if-ne v0, p1, :fine

    const/4 v0, 0x0

    iput-object v0, p0, Lit/machiavelli/altavolo/v3/Voce;->attesa:Landroid/webkit/PermissionRequest;

    :fine
    return-void
.end method

# Android ha risposto alla richiesta del microfono
.method public risposta(I)V
    .locals 2

    const/4 v0, 0x7

    if-ne p1, v0, :fine

    iget-object v0, p0, Lit/machiavelli/altavolo/v3/Voce;->attesa:Landroid/webkit/PermissionRequest;

    if-eqz v0, :fine

    const/4 v1, 0x0

    iput-object v1, p0, Lit/machiavelli/altavolo/v3/Voce;->attesa:Landroid/webkit/PermissionRequest;

    invoke-direct {p0}, Lit/machiavelli/altavolo/v3/Voce;->permesso()Z

    move-result v1

    if-eqz v1, :nega

    invoke-static {v0}, Lit/machiavelli/altavolo/v3/Voce;->concedi(Landroid/webkit/PermissionRequest;)V

    return-void

    :nega
    invoke-virtual {v0}, Landroid/webkit/PermissionRequest;->deny()V

    :fine
    return-void
.end method
