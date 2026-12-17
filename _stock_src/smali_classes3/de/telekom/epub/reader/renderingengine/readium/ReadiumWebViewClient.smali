.class public Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;
.super Landroid/webkit/WebViewClient;
.source "ReadiumWebViewClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$EpubWebChromeClient;,
        Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;,
        Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;,
        Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;
    }
.end annotation


# static fields
.field private static final HTTP:Ljava/lang/String; = "http"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final UTF_8:Ljava/lang/String; = "utf-8"


# instance fields
.field TAG:Ljava/lang/String;

.field private assetCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;

.field private packageInfo:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;

.field private webViewCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;)V
    .locals 1

    .line 84
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 47
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->TAG:Ljava/lang/String;

    .line 85
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->packageInfo:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;

    .line 86
    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->assetCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;

    .line 87
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->webViewCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private cleanResourceUrl(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    const-string v0, "http://127.0.0.1:8080"

    .line 335
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    .line 336
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string v0, "file:///android_asset/readium-shared-js/"

    .line 338
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string v0, "file://"

    .line 339
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 342
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->packageInfo:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;->getBasePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 343
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2f

    if-eq v3, v4, :cond_2

    .line 344
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 346
    :cond_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v4, :cond_3

    .line 347
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 349
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 351
    :cond_4
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v4, :cond_5

    const/4 v0, 0x1

    .line 352
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_5
    if-nez p2, :cond_7

    const/16 p2, 0x3f

    .line 356
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-ltz p2, :cond_6

    .line 358
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_6
    const/16 p2, 0x23

    .line 361
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-ltz p2, :cond_7

    .line 363
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_7
    return-object p1
.end method

.method private evaluateJavascript(Ljava/lang/String;)V
    .locals 3

    .line 117
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WebView evaluateJavascript: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\nWebView loadUrl() API"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->webViewCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "javascript:var exec = function(){\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n}; exec();"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;->evaluateJavascript(Ljava/lang/String;)V

    return-void
.end method

.method private handleCustomCss(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 4

    const-string v0, ".*customCSS_.*"

    .line 237
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 239
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->assetCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object p1

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 241
    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->getRegularFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;

    move-result-object v1

    .line 242
    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->getItalicFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;

    move-result-object v2

    .line 243
    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->getBoldFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;

    move-result-object v3

    .line 244
    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->getBoldItalicFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;

    move-result-object p1

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 247
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v1, "text/css"

    const-string v2, "utf-8"

    invoke-direct {v0, v1, v2, p1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private handleCustomFont(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 6

    const-string v0, "utf-8"

    const-string v1, ".*customFont/.*"

    .line 217
    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const-string v1, ".*system/fonts.*"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v2

    .line 218
    :cond_1
    :goto_0
    sget-object v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    const-string v3, "font.otf inject ..."

    invoke-static {v1, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "customFont/"

    .line 220
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    .line 221
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v3, ""

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 222
    sget-object v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fontPathOnSystem = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    new-instance p1, Landroid/webkit/WebResourceResponse;

    const-string v2, "font/opentype"

    invoke-direct {p1, v2, v0, v1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 227
    :catch_0
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    const-string v1, "font.otf asset fail!"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 229
    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p1, v2, v0, v1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1
.end method

.method private handleFileUrl(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;)Landroid/webkit/WebResourceResponse;
    .locals 5

    const/16 v0, 0x2e

    .line 290
    invoke-virtual {p2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    .line 292
    sget-object v3, Lorg/readium/sdk/android/launcher/util/EpubServer;->MIME_TYPES:Ljava/util/Map;

    add-int/2addr v0, v1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    const-string v0, "application/octet-stream"

    .line 298
    :cond_1
    invoke-interface {p3, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;->getManifestItem(Ljava/lang/String;)Lorg/readium/sdk/android/ManifestItem;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 299
    invoke-virtual {p2}, Lorg/readium/sdk/android/ManifestItem;->getMediaType()Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    :cond_2
    move-object p3, v2

    :goto_1
    const-string v3, "application/xhtml+xml"

    .line 300
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "application/xml"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    if-eqz p3, :cond_3

    .line 301
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_3

    move-object v0, p3

    :cond_3
    const-string p3, "file:"

    .line 305
    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7

    const-string p3, "readium-shared-js_all.js"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_7

    if-nez p2, :cond_4

    return-object v2

    .line 310
    :cond_4
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->cleanResourceUrl(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 311
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "http://127.0.0.1:8080/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 312
    sget-object p2, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FILE to HTTP REDIRECT: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    :try_start_0
    new-instance p2, Ljava/net/URL;

    invoke-direct {p2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p2

    const/4 p3, 0x0

    .line 316
    invoke-virtual {p2, p3}, Ljava/net/URLConnection;->setUseCaches(Z)V

    .line 317
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5

    const-string p3, "text/html"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    :cond_5
    const-string p3, "Accept-Ranges"

    const-string v1, "none"

    .line 318
    invoke-virtual {p2, p3, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    :cond_6
    invoke-virtual {p2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 321
    new-instance p3, Landroid/webkit/WebResourceResponse;

    invoke-direct {p3, v0, v2, p2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p3

    :catch_0
    move-exception p2

    .line 323
    sget-object p3, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FAIL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -- "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7
    return-object v2
.end method

.method private handleHyphens(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 7

    const-string v0, ".*hyphenator/patterns/.*"

    .line 253
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "text/javascript"

    const-string v2, ""

    const/4 v3, 0x0

    const-string v4, "utf-8"

    if-eqz v0, :cond_0

    .line 254
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    const-string v5, "patterns inject ..."

    invoke-static {v0, v5}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "/"

    .line 256
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 257
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "hyphenator/patterns/"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 259
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "patternPathOnSystem = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    new-instance p1, Landroid/webkit/WebResourceResponse;

    invoke-direct {p1, v1, v4, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 265
    :catch_0
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "patterns asset "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " fail!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p1, v3, v4, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    :cond_0
    const-string v0, ".*hyphenator.js"

    .line 272
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 273
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    const-string v0, "hyphenator.js inject ..."

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :try_start_1
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->assetCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;

    const-string v0, "customHyphenator.js"

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;->getAsset(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 282
    new-instance v0, Landroid/webkit/WebResourceResponse;

    invoke-direct {v0, v1, v4, p1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v0

    :catch_1
    move-exception p1

    .line 278
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 279
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    const-string v0, "hyphenator.js asset fail!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p1, v3, v4, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    :cond_1
    return-object v3
.end method

.method private handleReaderPayloads(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 10

    const-string v0, ""

    const-string v1, "utf-8"

    .line 174
    sget-object v2, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->READER_PAYLOADS_FOLDER:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_7

    .line 175
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v8, -0x7e34a06b

    if-eq v2, v8, :cond_2

    const v8, -0x2edaa4bb

    if-eq v2, v8, :cond_1

    const v8, -0x2944712e

    if-eq v2, v8, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "readium_MathJax.js"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const-string v2, "readium_Annotations.css"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    const-string v2, "Text/reader-payloads/fonts.js"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x2

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v2, -0x1

    :goto_1
    if-eqz v2, :cond_6

    if-eq v2, v7, :cond_5

    if-eq v2, v5, :cond_4

    .line 186
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "reader-payloads/"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_4
    const-string v2, "reader-payloads/fonts.js"

    goto :goto_2

    :cond_5
    const-string v2, "reader-payloads/MathJax.js"

    goto :goto_2

    :cond_6
    const-string v2, "reader-payloads/annotations.css"

    goto :goto_2

    .line 189
    :cond_7
    sget-object v2, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->READIUM_SHARED_JS_FOLDER:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 190
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "readium-shared-js/"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_8
    move-object v2, v6

    :goto_2
    if-eqz v2, :cond_10

    const-string v8, "."

    .line 194
    invoke-virtual {p1, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v8, v7

    invoke-virtual {p1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 197
    :try_start_0
    iget-object v8, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->assetCallback:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;

    invoke-interface {v8, v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;->getAsset(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 202
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/16 v9, 0xd49

    if-eq v8, v9, :cond_b

    const v3, 0x18203

    if-eq v8, v3, :cond_a

    const v3, 0x3107ab

    if-eq v8, v3, :cond_9

    goto :goto_3

    :cond_9
    const-string v3, "html"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v3, 0x2

    goto :goto_4

    :cond_a
    const-string v3, "css"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v3, 0x1

    goto :goto_4

    :cond_b
    const-string v8, "js"

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_4

    :cond_c
    :goto_3
    const/4 v3, -0x1

    :goto_4
    if-eqz v3, :cond_f

    if-eq v3, v7, :cond_e

    if-eq v3, v5, :cond_d

    .line 210
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p1, v6, v1, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 208
    :cond_d
    new-instance p1, Landroid/webkit/WebResourceResponse;

    const-string v0, "text/html"

    invoke-direct {p1, v0, v1, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 206
    :cond_e
    new-instance p1, Landroid/webkit/WebResourceResponse;

    const-string v0, "text/css"

    invoke-direct {p1, v0, v1, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 204
    :cond_f
    new-instance p1, Landroid/webkit/WebResourceResponse;

    const-string v0, "text/js"

    invoke-direct {p1, v0, v1, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 199
    :catch_0
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    const-string v2, "asset failed!"

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p1, v6, v1, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    :cond_10
    return-object v6
.end method


# virtual methods
.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 102
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onLoadResource: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 97
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPageFinished: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 92
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onPageStarted: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 4

    const-string v0, "utf-8"

    if-eqz p2, :cond_7

    const-string v1, "undefined"

    if-eq p2, v1, :cond_7

    .line 125
    sget-object v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "interceptRequest "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "http://127.0.0.1:8080"

    .line 129
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "http"

    .line 131
    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-nez v1, :cond_0

    .line 132
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v1, 0x0

    .line 135
    invoke-direct {p0, p2, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->cleanResourceUrl(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\/?\\d*\\/readium_epubReadingSystem_inject.js"

    .line 137
    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p1, "var epubRSInject =\nfunction(win) {\nvar ret = \'\';\nret += win.location.href;\nret += \' ---- \';\nif (win.frames)\n{\nfor (var i = 0; i < win.frames.length; i++)\n{\nvar iframe = win.frames[i];\nret += \' IFRAME \';\nif (iframe.readium_set_epubReadingSystem)\n{\nret += \' EPBRS \';\niframe.readium_set_epubReadingSystem(window.navigator.epubReadingSystem/*, window.TextSelection*/);\n}\nret += epubRSInject(iframe);\n}\n}\nreturn ret;\n};\nepubRSInject(window);"

    .line 138
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->evaluateJavascript(Ljava/lang/String;)V

    .line 139
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance p2, Ljava/io/ByteArrayInputStream;

    const-string v1, "(function(){})()"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/javascript"

    invoke-direct {p1, v1, v0, p2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 142
    :cond_1
    invoke-direct {p0, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->handleReaderPayloads(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 147
    :cond_2
    invoke-direct {p0, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->handleCustomFont(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    .line 152
    :cond_3
    invoke-direct {p0, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->handleCustomCss(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    if-eqz v0, :cond_4

    return-object v0

    .line 157
    :cond_4
    invoke-direct {p0, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->handleHyphens(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    if-eqz v0, :cond_5

    return-object v0

    .line 162
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->packageInfo:Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;

    invoke-direct {p0, p2, v1, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->handleFileUrl(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    if-eqz v0, :cond_6

    return-object v0

    .line 167
    :cond_6
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 169
    :cond_7
    new-instance p1, Landroid/webkit/WebResourceResponse;

    const/4 p2, 0x0

    new-instance v1, Ljava/io/ByteArrayInputStream;

    const-string v2, ""

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p1, p2, v0, v1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    .line 107
    sget-object p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shouldOverrideUrlLoading: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isExternalLinkEnabled()Z

    const/4 p1, 0x0

    return p1
.end method
