.class public final Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;
.super Ljava/lang/Object;
.source "BitmapIntegerArrayRingBuffer.java"


# static fields
.field static INSTANCE:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;


# instance fields
.field final bitmapBuffer:[[I

.field position:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    new-instance v0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;-><init>(I)V

    sput-object v0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->INSTANCE:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->position:I

    .line 26
    new-array p1, p1, [[I

    iput-object p1, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->bitmapBuffer:[[I

    .line 27
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->bitmapBuffer:[[I

    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 28
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v2

    mul-int v1, v1, v2

    new-array v1, v1, [I

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static getInstance()Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;
    .locals 1

    .line 21
    sget-object v0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->INSTANCE:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    return-object v0
.end method


# virtual methods
.method public getNextBuffer()[I
    .locals 3

    .line 34
    invoke-virtual {p0}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->getNextBufferPosition()I

    move-result v0

    .line 35
    sget-boolean v1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v1, :cond_0

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BitmapIntegerArrayRingBuffer, returning buffer no: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ringBuffer"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->bitmapBuffer:[[I

    aget-object v0, v1, v0

    return-object v0
.end method

.method getNextBufferPosition()I
    .locals 2

    .line 43
    iget v0, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->position:I

    iget-object v1, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->bitmapBuffer:[[I

    array-length v1, v1

    rem-int/2addr v0, v1

    return v0
.end method
