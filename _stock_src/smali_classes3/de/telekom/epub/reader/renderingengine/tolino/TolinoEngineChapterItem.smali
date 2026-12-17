.class public Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineChapterItem;
.super Lde/telekom/epub/reader/menu/ChapterItem;
.source "TolinoEngineChapterItem.java"


# instance fields
.field private anchor:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/reader/menu/ChapterItem;-><init>(Ljava/lang/String;II)V

    .line 12
    iput-object p4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineChapterItem;->anchor:Ljava/lang/String;

    return-void
.end method
