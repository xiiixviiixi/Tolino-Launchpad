.class public Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;
.super Ljava/lang/Object;
.source "TolinoEngineJsInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;,
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;,
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;,
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;,
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$ChapterInfoCallback;
    }
.end annotation


# static fields
.field public static final JS_ID:Ljava/lang/String; = "WebreaderJsInterface"


# instance fields
.field private callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

.field private chapterInfoCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$ChapterInfoCallback;

.field private dogearUpdateCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;

.field private entitlement:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;

.field private fontsRegisteredCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;

.field private pageRenderedCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    .line 19
    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->entitlement:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;

    return-void
.end method

.method private setEntitlement(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)V
    .locals 2

    .line 61
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    const-string v1, "{\"action\":\"setDevMode\",\"params\":true}"

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;->injegt(Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    invoke-virtual {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getJsonSetter()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;->injegt(Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 64
    invoke-virtual {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getJsonSetter()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "Setting entitlement: %s"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    const-string v0, "{\"action\":\"updateSettings\",\"params\":{\"readingMode\":\"paged\",\"renderPageNumbers\":false,\"useVolumeKeys\":false}}"

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;->injegt(Ljava/lang/String;)V

    .line 70
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    const-string v0, "{\"action\":\"enableProblemReport\",\"params\":true}"

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;->injegt(Ljava/lang/String;)V

    .line 73
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    const-string v0, "{\"action\":\"setUILanguage\",\"params\":\"de_DE\"}"

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;->injegt(Ljava/lang/String;)V

    .line 76
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    const-string v0, "{\"action\":\"setFontMaxFileSize\",\"params\":2100000}"

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;->injegt(Ljava/lang/String;)V

    .line 79
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->callback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;

    const-string v0, "{\"action\":\"INIT_COMPLETE\"}"

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;->injegt(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public postMessage(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "WebreaderJsInterface.postMessage: %s"

    .line 24
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "\"topic\":\"INIT\""

    .line 26
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 27
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->entitlement:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setEntitlement(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)V

    goto/16 :goto_0

    :cond_0
    const-string v0, "\"topic\":\"rx.page.info\""

    .line 29
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 30
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->pageRenderedCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    if-eqz v0, :cond_6

    .line 31
    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;->onPageInfo(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "\"topic\":\"rx.bookmark.store\""

    .line 34
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 35
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->pageRenderedCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    if-eqz v0, :cond_6

    .line 36
    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;->onBookmarkInfo(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v0, "\"topic\":\"rx.journal\""

    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 40
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->pageRenderedCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    if-eqz v0, :cond_6

    .line 41
    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;->onWordcountInfo(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string v0, "\"topic\":\"rx.dogear."

    .line 44
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 45
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->dogearUpdateCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;

    if-eqz v0, :cond_6

    const-string v1, "\"topic\":\"rx.dogear.remove\""

    .line 46
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;->onDogearUpdate(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_4
    const-string v0, "\"topic\":\"rx.info\""

    .line 49
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "goToNextPage: last page in publication"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 50
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->pageRenderedCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;->onLastPage()V

    goto :goto_0

    :cond_5
    const-string v0, "\"topic\":\"rx.font.register\""

    .line 52
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 53
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->fontsRegisteredCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;

    if-eqz p1, :cond_6

    .line 54
    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;->onFontsRegistered()V

    :cond_6
    :goto_0
    return-void
.end method

.method public setChapterInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$ChapterInfoCallback;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->chapterInfoCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$ChapterInfoCallback;

    return-void
.end method

.method public setDogearUpdateCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->dogearUpdateCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;

    return-void
.end method

.method public setOnFontsRegisteredListener(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->fontsRegisteredCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;

    return-void
.end method

.method public setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->pageRenderedCallback:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    return-void
.end method
