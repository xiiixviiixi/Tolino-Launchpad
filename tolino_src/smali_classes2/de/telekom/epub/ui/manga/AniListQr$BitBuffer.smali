.class final Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;
.super Ljava/lang/Object;
.source "AniListQr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/AniListQr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BitBuffer"
.end annotation


# instance fields
.field private count:I

.field private current:I

.field private final out:Ljava/io/ByteArrayOutputStream;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 347
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 348
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->out:Ljava/io/ByteArrayOutputStream;

    .line 349
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->current:I

    .line 350
    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->count:I

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/manga/AniListQr$1;)V
    .registers 2

    .line 347
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;-><init>()V

    return-void
.end method


# virtual methods
.method append(II)V
    .registers 6

    .line 353
    add-int/lit8 p2, p2, -0x1

    :goto_2
    if-ltz p2, :cond_26

    .line 354
    iget v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->current:I

    shl-int/lit8 v0, v0, 0x1

    ushr-int v1, p1, p2

    and-int/lit8 v1, v1, 0x1

    or-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->current:I

    .line 355
    iget v1, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->count:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->count:I

    .line 356
    const/16 v2, 0x8

    if-ne v1, v2, :cond_23

    .line 357
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->out:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 358
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->current:I

    .line 359
    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->count:I

    .line 353
    :cond_23
    add-int/lit8 p2, p2, -0x1

    goto :goto_2

    .line 362
    :cond_26
    return-void
.end method

.method length()I
    .registers 3

    .line 365
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->out:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    iget v1, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->count:I

    add-int/2addr v0, v1

    return v0
.end method

.method toByteArray()[B
    .registers 4

    .line 369
    iget v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->count:I

    if-lez v0, :cond_f

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->out:Ljava/io/ByteArrayOutputStream;

    iget v2, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->current:I

    rsub-int/lit8 v0, v0, 0x8

    shl-int v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 370
    :cond_f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQr$BitBuffer;->out:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method
