.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;
.super Lde/telekom/epub/reader/menu/ChapterItem;
.source "TolinoRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TengChapter"
.end annotation


# instance fields
.field private anchor:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    .line 949
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    .line 950
    invoke-direct {p0, p2, p3, p4}, Lde/telekom/epub/reader/menu/ChapterItem;-><init>(Ljava/lang/String;II)V

    .line 951
    iput-object p5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->anchor:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getAnchor1()Ljava/lang/String;
    .locals 3

    .line 955
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->anchor:Ljava/lang/String;

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 956
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->anchor:Ljava/lang/String;

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getAnchor2()Ljava/lang/String;
    .locals 2

    .line 960
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->anchor:Ljava/lang/String;

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const-string v0, "null"

    goto :goto_0

    .line 961
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->anchor:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
