.class final Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;
.super Ljava/lang/Object;
.source "MangaPages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaPages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EpubIndex"
.end annotation


# instance fields
.field cover:Ljava/lang/String;

.field pages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->pages:Ljava/util/ArrayList;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/manga/MangaPages$1;)V
    .registers 2

    .line 200
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;-><init>()V

    return-void
.end method
