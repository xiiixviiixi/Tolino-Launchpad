.class final Lde/telekom/epub/ui/manga/MangaStore$Series;
.super Ljava/lang/Object;
.source "MangaStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Series"
.end annotation


# instance fields
.field final folder:Z

.field format:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field lastOpened:J

.field lastVolumeIndex:I

.field library:Z

.field readPages:I

.field status:I

.field final title:Ljava/lang/String;

.field totalPages:I

.field final volumes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Volume;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 7

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    .line 78
    const-string v0, "CBZ"

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    .line 81
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    .line 82
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastVolumeIndex:I

    .line 83
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastOpened:J

    .line 84
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    .line 98
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    .line 99
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    .line 100
    iput-boolean p3, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    .line 101
    return-void
.end method


# virtual methods
.method percent()I
    .registers 8

    .line 87
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    const/4 v1, 0x0

    const/16 v2, 0x64

    if-lez v0, :cond_1a

    .line 88
    iget v3, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    int-to-long v3, v3

    const-wide/16 v5, 0x64

    mul-long v3, v3, v5

    int-to-long v5, v0

    div-long/2addr v3, v5

    long-to-int v0, v3

    .line 89
    if-gez v0, :cond_14

    goto :goto_15

    :cond_14
    move v1, v0

    .line 90
    :goto_15
    if-le v1, v2, :cond_18

    goto :goto_19

    :cond_18
    move v2, v1

    .line 91
    :goto_19
    return v2

    .line 93
    :cond_1a
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_20

    return v2

    .line 94
    :cond_20
    return v1
.end method

.method volumeNumber()I
    .registers 4

    .line 104
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 105
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastVolumeIndex:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method
