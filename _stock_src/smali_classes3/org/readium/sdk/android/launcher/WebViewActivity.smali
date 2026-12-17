.class public Lorg/readium/sdk/android/launcher/WebViewActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "WebViewActivity.java"

# interfaces
.implements Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;,
        Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebChromeClient;,
        Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;
    }
.end annotation


# static fields
.field private static final ASSET_PREFIX:Ljava/lang/String; = "file:///android_asset/readium-shared-js/"

.field private static final INJECT_EPUB_RSO_SCRIPT_1:Ljava/lang/String; = "window.readium_set_epubReadingSystem = function (obj) {\nwindow.navigator.epubReadingSystem = obj;\nwindow.readium_set_epubReadingSystem = undefined;\nvar el1 = document.getElementById(\"readium_epubReadingSystem_inject1\");\nif (el1 && el1.parentNode) { el1.parentNode.removeChild(el1); }\nvar el2 = document.getElementById(\"readium_epubReadingSystem_inject2\");\nif (el2 && el2.parentNode) { el2.parentNode.removeChild(el2); }\n};"

.field private static final INJECT_EPUB_RSO_SCRIPT_2:Ljava/lang/String; = "var epubRSInject =\nfunction(win) {\nvar ret = \'\';\nret += win.location.href;\nret += \' ---- \';\nif (win.frames)\n{\nfor (var i = 0; i < win.frames.length; i++)\n{\nvar iframe = win.frames[i];\nret += \' IFRAME \';\nif (iframe.readium_set_epubReadingSystem)\n{\nret += \' EPBRS \';\niframe.readium_set_epubReadingSystem(window.navigator.epubReadingSystem);\n}\nret += epubRSInject(iframe);\n}\n}\nreturn ret;\n};\nepubRSInject(window);"

.field private static final INJECT_HEAD_EPUB_RSO_1:Ljava/lang/String; = "<script id=\"readium_epubReadingSystem_inject1\" type=\"text/javascript\">\n//<![CDATA[\nwindow.readium_set_epubReadingSystem = function (obj) {\nwindow.navigator.epubReadingSystem = obj;\nwindow.readium_set_epubReadingSystem = undefined;\nvar el1 = document.getElementById(\"readium_epubReadingSystem_inject1\");\nif (el1 && el1.parentNode) { el1.parentNode.removeChild(el1); }\nvar el2 = document.getElementById(\"readium_epubReadingSystem_inject2\");\nif (el2 && el2.parentNode) { el2.parentNode.removeChild(el2); }\n};\n//]]>\n</script>"

.field private static final INJECT_HEAD_EPUB_RSO_2:Ljava/lang/String; = "<script id=\"readium_epubReadingSystem_inject2\" type=\"text/javascript\" src=\"/%d/readium_epubReadingSystem_inject.js\"> </script>"

.field private static final INJECT_HEAD_MATHJAX:Ljava/lang/String; = "<script type=\"text/javascript\" src=\"/readium_MathJax.js\"> </script>"

.field private static final PAYLOAD_ANNOTATIONS_CSS_ASSET:Ljava/lang/String; = "reader-payloads/annotations.css"

.field private static final PAYLOAD_MATHJAX_ASSET:Ljava/lang/String; = "reader-payloads/MathJax.js"

.field private static final READER_SKELETON:Ljava/lang/String; = "file:///android_asset/readium-shared-js/reader.html"

.field private static final TAG:Ljava/lang/String; = "WebViewActivity"


# instance fields
.field private final dataPreProcessor:Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

.field private mContainer:Lorg/readium/sdk/android/Container;

.field private mEpubRsoInjectCounter:I

.field private mIsMoAvailable:Z

.field private mIsMoPlaying:Z

.field private mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

.field private mPackage:Lorg/readium/sdk/android/Package;

.field private mPageInfo:Landroid/widget/TextView;

.field private mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

.field private mServer:Lorg/readium/sdk/android/launcher/util/EpubServer;

.field private mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

.field private mWebview:Landroid/webkit/WebView;

.field private final quiet:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 87
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->quiet:Z

    .line 153
    new-instance v1, Lorg/readium/sdk/android/launcher/WebViewActivity$1;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$1;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity;)V

    iput-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->dataPreProcessor:Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

    .line 206
    iput v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mEpubRsoInjectCounter:I

    return-void
.end method

.method static synthetic access$004(Lorg/readium/sdk/android/launcher/WebViewActivity;)I
    .locals 1

    .line 87
    iget v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mEpubRsoInjectCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mEpubRsoInjectCounter:I

    return v0
.end method

.method static synthetic access$100(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$1000(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/Container;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mContainer:Lorg/readium/sdk/android/Container;

    return-object p0
.end method

.method static synthetic access$200(Lorg/readium/sdk/android/launcher/WebViewActivity;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/android/launcher/WebViewActivity;->cleanResourceUrl(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/Package;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mPackage:Lorg/readium/sdk/android/Package;

    return-object p0
.end method

.method static synthetic access$400(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/widget/TextView;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mPageInfo:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    return-object p0
.end method

.method static synthetic access$600(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    return-object p0
.end method

.method static synthetic access$700(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    return-object p0
.end method

.method static synthetic access$802(Lorg/readium/sdk/android/launcher/WebViewActivity;Z)Z
    .locals 0

    .line 87
    iput-boolean p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mIsMoAvailable:Z

    return p1
.end method

.method static synthetic access$902(Lorg/readium/sdk/android/launcher/WebViewActivity;Z)Z
    .locals 0

    .line 87
    iput-boolean p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mIsMoPlaying:Z

    return p1
.end method

.method private cleanResourceUrl(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    const-string v0, "http://127.0.0.1:8080"

    .line 605
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    .line 606
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string v0, "file:///android_asset/readium-shared-js/"

    .line 608
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string v0, "file://"

    .line 609
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 612
    :goto_0
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getBasePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 613
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2f

    if-eq v3, v4, :cond_2

    .line 614
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 616
    :cond_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v4, :cond_3

    .line 617
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 619
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 622
    :cond_4
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v4, :cond_5

    const/4 v0, 0x1

    .line 623
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_5
    if-nez p2, :cond_7

    const/16 p2, 0x3f

    .line 627
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-ltz p2, :cond_6

    .line 629
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_6
    const/16 p2, 0x23

    .line 632
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-ltz p2, :cond_7

    .line 634
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_7
    return-object p1
.end method

.method private initWebView()V
    .locals 3

    .line 306
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 307
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v0, v2, :cond_0

    .line 308
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 310
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x10

    if-lt v0, v2, :cond_1

    .line 311
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 313
    :cond_1
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    new-instance v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 314
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    new-instance v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebChromeClient;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebChromeClient;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 316
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    new-instance v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity;)V

    const-string v2, "LauncherUI"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private showSettings()V
    .locals 4

    .line 357
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 358
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 359
    new-instance v2, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    invoke-direct {v2, p0, v3}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;-><init>(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    const-string v3, "dialog"

    .line 360
    invoke-virtual {v2, v0, v3}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 361
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V
    .locals 1

    .line 370
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    .line 371
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {v0, p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 349
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lorg/readium/sdk/android/launcher/R$id;->left:I

    if-ne v0, v1, :cond_0

    .line 350
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageLeft()V

    goto :goto_0

    .line 351
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lorg/readium/sdk/android/launcher/R$id;->right:I

    if-ne p1, v0, :cond_1

    .line 352
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageRight()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 210
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 211
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->activity_web_view:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->setContentView(I)V

    .line 213
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->webview:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    .line 214
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x13

    if-lt p1, v0, :cond_0

    .line 215
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    iput v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 216
    invoke-static {p1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 219
    :cond_0
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->page_info:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mPageInfo:Landroid/widget/TextView;

    .line 220
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->initWebView()V

    .line 222
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 223
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 224
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 225
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 226
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2, v2}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mContainer:Lorg/readium/sdk/android/Container;

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 228
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object p1

    const-string v1, "container_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/readium/sdk/android/launcher/ContainerHolder;->get(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mContainer:Lorg/readium/sdk/android/Container;

    .line 230
    :cond_3
    :goto_0
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mContainer:Lorg/readium/sdk/android/Container;

    const-string v1, "WebViewActivity"

    if-nez p1, :cond_4

    const-string p1, "mContainer == null -> finish()"

    .line 231
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->finish()V

    return-void

    .line 235
    :cond_4
    invoke-virtual {p1}, Lorg/readium/sdk/android/Container;->getDefaultPackage()Lorg/readium/sdk/android/Package;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mPackage:Lorg/readium/sdk/android/Package;

    const-string v3, "http://127.0.0.1:8080/"

    .line 238
    invoke-virtual {p1, v3, v2}, Lorg/readium/sdk/android/Package;->setRootUrls(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    const-string p1, "openPageRequestData"

    .line 241
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "json="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->fromJSON(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Constants.OPEN_PAGE_REQUEST_DATA should be a valid JSON object: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 258
    :cond_5
    :goto_1
    new-instance p1, Lorg/readium/sdk/android/launcher/util/EpubServer;

    const/16 v5, 0x1f90

    iget-object v6, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mPackage:Lorg/readium/sdk/android/Package;

    const/4 v7, 0x0

    iget-object v8, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->dataPreProcessor:Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

    const-string v4, "127.0.0.1"

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lorg/readium/sdk/android/launcher/util/EpubServer;-><init>(Ljava/lang/String;ILorg/readium/sdk/android/Package;ZLorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;)V

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mServer:Lorg/readium/sdk/android/launcher/util/EpubServer;

    .line 260
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/util/EpubServer;->startServer()V

    .line 263
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    const-string v0, "file:///android_asset/readium-shared-js/reader.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 264
    iput-object v2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    .line 268
    new-instance p1, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    new-instance v0, Lorg/readium/sdk/android/launcher/WebViewActivity$2;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$2;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity;)V

    invoke-direct {p1, v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;-><init>(Lorg/readium/sdk/android/launcher/model/ReadiumJSApi$JSLoader;)V

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .line 376
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    sget v1, Lorg/readium/sdk/android/launcher/R$menu;->web_view:I

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 378
    sget v0, Lorg/readium/sdk/android/launcher/R$id;->mo_previous:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 379
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->mo_next:I

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 380
    sget v2, Lorg/readium/sdk/android/launcher/R$id;->mo_play:I

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 381
    sget v3, Lorg/readium/sdk/android/launcher/R$id;->mo_pause:I

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    .line 385
    iget-boolean v3, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mIsMoAvailable:Z

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 386
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mIsMoAvailable:Z

    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 388
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mIsMoAvailable:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 389
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mIsMoPlaying:Z

    xor-int/2addr v0, v1

    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 390
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mIsMoPlaying:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_0
    return v1
.end method

.method protected onDestroy()V
    .locals 2

    .line 278
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    .line 279
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mServer:Lorg/readium/sdk/android/launcher/util/EpubServer;

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/util/EpubServer;->stop()V

    .line 280
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    const-string v1, "file:///android_asset/readium-shared-js/reader.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 281
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 282
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 283
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 284
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 285
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 0

    .line 320
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    const/4 p1, 0x0

    return p1
.end method

.method protected onPause()V
    .locals 2

    .line 290
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    .line 291
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 292
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 298
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 299
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 300
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    :cond_0
    return-void
.end method

.method public onViewerSettingsChange(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V
    .locals 0

    .line 366
    invoke-direct {p0, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    return-void
.end method
