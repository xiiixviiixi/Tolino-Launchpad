.class final Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;
.super Ljava/lang/Object;
.source "HardcoverSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/hardcover/HardcoverSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Book"
.end annotation


# instance fields
.field authors:Ljava/lang/String;

.field contentPath:Ljava/lang/String;

.field currentPage:I

.field deliverableId:Ljava/lang/String;

.field finished:Z

.field lastRead:J

.field pageCount:I

.field progress:F

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->deliverableId:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    .line 46
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    .line 47
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    .line 48
    iput v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->pageCount:I

    .line 49
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->finished:Z

    .line 50
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->lastRead:J

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/hardcover/HardcoverSync$1;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;-><init>()V

    return-void
.end method
