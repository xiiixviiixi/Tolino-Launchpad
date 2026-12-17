.class public Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;
.super Ljava/lang/Object;
.source "TolinoRenderingEngineApi.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Ljava/util/List;)Ljava/lang/String;
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->parseFontUris(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Lde/telekom/epub/reader/model/ViewingConfig;)Ljava/lang/String;
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->parseSettings(Lde/telekom/epub/reader/model/ViewingConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private parseFontUris(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    .line 188
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 191
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    const-string v2, ","

    .line 192
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v2, "\""

    .line 194
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string p1, "]"

    .line 196
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private parseSettings(Lde/telekom/epub/reader/model/ViewingConfig;)Ljava/lang/String;
    .locals 4

    if-eqz p1, :cond_1

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{"

    .line 206
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "textAlign:\""

    .line 207
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getTextAlign()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "fontType:\""

    .line 208
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "publisher"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "Publisher"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "fontSize:"

    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->getFontSizeConverted(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "lineHeight:"

    .line 210
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLineHeight()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "fontWeight:"

    .line 211
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontWeight()I

    move-result v2

    const/16 v3, 0x64

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "letterSpace:"

    .line 212
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLetterSpace()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "wordSpace:"

    .line 213
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getWordSpace()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "columnGap:"

    .line 214
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getColumnGap()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "pageMargin:"

    .line 215
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getPageMargin()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}"

    .line 216
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TolinoRenderingEngineApi"

    .line 218
    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string v0, "{}"

    :goto_1
    if-nez p1, :cond_2

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v1, "ViewingConfig is NULL!"

    .line 221
    invoke-static {v1, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    return-object v0
.end method


# virtual methods
.method public addDogear(Landroid/webkit/WebView;Landroid/content/Context;)V
    .locals 2

    .line 145
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$9;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$9;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getChapterInfo(Landroid/webkit/WebView;Landroid/content/Context;Landroid/webkit/ValueCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/content/Context;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 78
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;

    invoke-direct {v1, p0, p2, p1, p3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Landroid/webkit/WebView;Landroid/webkit/ValueCallback;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getFontSizeConverted(F)I
    .locals 6

    mul-float v0, p1, p1

    float-to-double v0, v0

    const-wide v2, -0x409f9db22d0e5604L    # -0.002

    .line 227
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    float-to-double v2, p1

    const-wide v4, 0x3ff43126e978d4feL    # 1.262

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    add-double/2addr v0, v2

    const-wide v2, 0x3fe1e353f7ced917L    # 0.559

    add-double/2addr v0, v2

    double-to-int v0, v0

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fontsize from :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public initUserFonts(Landroid/webkit/WebView;Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 106
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;

    invoke-direct {v1, p0, p2, p3, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Ljava/util/List;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public nextPage(Landroid/webkit/WebView;Landroid/content/Context;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 34
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 35
    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$2;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$2;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public openChapterAtAnchorId(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 92
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v7, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$6;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$6;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public openPage(Landroid/webkit/WebView;Landroid/content/Context;II)V
    .locals 8

    .line 64
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v7, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;IILandroid/webkit/WebView;)V

    invoke-virtual {v0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public openRmsdkPos(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 50
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$3;

    invoke-direct {v1, p0, p2, p3, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$3;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Ljava/lang/String;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public prevPage(Landroid/webkit/WebView;Landroid/content/Context;)V
    .locals 2

    .line 20
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$1;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public removeDogear(Landroid/webkit/WebView;Landroid/content/Context;)V
    .locals 2

    .line 159
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$10;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$10;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public toggleDogear(Landroid/webkit/WebView;Landroid/content/Context;)V
    .locals 2

    .line 173
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$11;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$11;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateViewingSettings(Landroid/webkit/WebView;Landroid/content/Context;Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 2

    .line 130
    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$8;

    invoke-direct {v1, p0, p2, p3, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$8;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Lde/telekom/epub/reader/model/ViewingConfig;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
