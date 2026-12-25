.class public final Lde/telekom/epub/ui/news/ImageLoader;
.super Ljava/lang/Object;
.source "ImageLoader.java"


# static fields
.field private static final BAYER:[I

.field private static final CONTRAST:F = 1.18f

.field private static final DISK_CACHE_MAX_FILES:I = 0x28

.field private static final EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final LEVELS:I = 0x10

.field private static final MAIN:Landroid/os/Handler;

.field private static final MEM:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static PIXELS:[I = null

.field private static final PIXEL_LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "TOLINO_NEWS"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 28
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_32

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->BAYER:[I

    .line 36
    new-instance v0, Lde/telekom/epub/ui/news/ImageLoader$1;

    const/high16 v1, 0x200000

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/news/ImageLoader$1;-><init>(I)V

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MEM:Landroid/util/LruCache;

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MAIN:Landroid/os/Handler;

    .line 44
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->EXEC:Ljava/util/concurrent/ExecutorService;

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->PIXEL_LOCK:Ljava/lang/Object;

    .line 46
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->PIXELS:[I

    return-void

    nop

    :array_32
    .array-data 4
        0x0
        0x8
        0x2
        0xa
        0xc
        0x4
        0xe
        0x6
        0x3
        0xb
        0x1
        0x9
        0xf
        0x7
        0xd
        0x5
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 3

    .line 24
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/news/ImageLoader;->loadBitmap(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/util/LruCache;
    .registers 1

    .line 24
    sget-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MEM:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 24
    sget-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/ImageView;)V
    .registers 12

    .line 52
    if-nez p3, :cond_3

    return-void

    .line 53
    :cond_3
    const/4 v0, 0x0

    if-eqz p1, :cond_4b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_d

    goto :goto_4b

    .line 58
    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 59
    invoke-virtual {p3, v6}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 60
    sget-object v1, Lde/telekom/epub/ui/news/ImageLoader;->MEM:Landroid/util/LruCache;

    invoke-virtual {v1, v6}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 61
    if-eqz v1, :cond_35

    .line 62
    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 63
    return-void

    .line 65
    :cond_35
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 67
    sget-object p0, Lde/telekom/epub/ui/news/ImageLoader;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lde/telekom/epub/ui/news/ImageLoader$2;

    move-object v2, v0

    move-object v4, p1

    move v5, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/news/ImageLoader$2;-><init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 88
    return-void

    .line 54
    :cond_4b
    :goto_4b
    const-string p0, ""

    invoke-virtual {p3, p0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 55
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 56
    return-void
.end method

.method private static loadBitmap(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 11

    .line 91
    const-string v0, "TOLINO_NEWS"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 92
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->newsCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "img_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".png"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 93
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5d

    .line 94
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 95
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v1, p0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 96
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 97
    if-eqz p0, :cond_5d

    return-object p0

    .line 100
    :cond_5d
    nop

    .line 102
    const/high16 p0, 0x400000

    const/4 v1, 0x0

    :try_start_61
    invoke-static {p1, p0}, Lde/telekom/epub/ui/news/NewsHttp;->fetch(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_f8

    .line 106
    nop

    .line 107
    if-eqz p0, :cond_f7

    array-length p1, p0

    if-nez p1, :cond_6d

    goto/16 :goto_f7

    .line 109
    :cond_6d
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 110
    const/4 v3, 0x1

    iput-boolean v3, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 111
    array-length v4, p0

    const/4 v5, 0x0

    invoke-static {p0, v5, v4, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 112
    iget v4, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v4, :cond_f6

    iget v4, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v4, :cond_84

    goto/16 :goto_f6

    .line 114
    :cond_84
    const/4 v4, 0x1

    .line 115
    :goto_85
    iget v6, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v6, v4

    mul-int/lit8 v7, p2, 0x2

    if-le v6, v7, :cond_8f

    mul-int/lit8 v4, v4, 0x2

    goto :goto_85

    .line 116
    :cond_8f
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 117
    iput v4, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 118
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v4, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 119
    array-length v4, p0

    invoke-static {p0, v5, v4, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 120
    if-nez p0, :cond_a2

    return-object v1

    .line 122
    :cond_a2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-le p1, p2, :cond_e6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-lez p1, :cond_e6

    .line 123
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    int-to-float v1, p2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v1, v4

    mul-float p1, p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 125
    :try_start_c4
    invoke-static {p0, p2, p1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 126
    if-eq p1, p0, :cond_ce

    .line 127
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_cd
    .catchall {:try_start_c4 .. :try_end_cd} :catchall_cf

    .line 128
    move-object p0, p1

    .line 132
    :cond_ce
    goto :goto_e6

    .line 130
    :catchall_cf
    move-exception p1

    .line 131
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "image scale failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :cond_e6
    :goto_e6
    invoke-static {p0}, Lde/telekom/epub/ui/news/ImageLoader;->process(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 136
    if-eq p1, p0, :cond_f2

    .line 138
    :try_start_ec
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_ef
    .catchall {:try_start_ec .. :try_end_ef} :catchall_f0

    .line 139
    :goto_ef
    goto :goto_f2

    :catchall_f0
    move-exception p0

    goto :goto_ef

    .line 141
    :cond_f2
    :goto_f2
    invoke-static {v2, p1}, Lde/telekom/epub/ui/news/ImageLoader;->savePng(Ljava/io/File;Landroid/graphics/Bitmap;)V

    .line 142
    return-object p1

    .line 112
    :cond_f6
    :goto_f6
    return-object v1

    .line 107
    :cond_f7
    :goto_f7
    return-object v1

    .line 103
    :catchall_f8
    move-exception p0

    .line 104
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "image fetch failed "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return-object v1
.end method

.method private static process(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 15

    .line 147
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 148
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 149
    mul-int v0, v8, v9

    .line 150
    sget-object v10, Lde/telekom/epub/ui/news/ImageLoader;->PIXEL_LOCK:Ljava/lang/Object;

    monitor-enter v10

    .line 151
    :try_start_d
    sget-object v1, Lde/telekom/epub/ui/news/ImageLoader;->PIXELS:[I

    .line 152
    array-length v2, v1

    if-ge v2, v0, :cond_18

    .line 153
    new-array v0, v0, [I

    .line 154
    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->PIXELS:[I

    move-object v11, v0

    goto :goto_19

    .line 152
    :cond_18
    move-object v11, v1

    .line 156
    :goto_19
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 157
    nop

    .line 158
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_27
    if-ge v1, v9, :cond_a1

    .line 159
    mul-int v2, v1, v8

    .line 160
    and-int/lit8 v3, v1, 0x3

    mul-int/lit8 v3, v3, 0x4

    .line 161
    const/4 v4, 0x0

    :goto_30
    if-ge v4, v8, :cond_9e

    .line 162
    add-int v5, v2, v4

    .line 163
    aget v6, v11, v5

    .line 164
    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    .line 165
    shr-int/lit8 v12, v6, 0x8

    and-int/lit16 v12, v12, 0xff

    .line 166
    and-int/lit16 v6, v6, 0xff

    .line 167
    const v13, 0x3e991687    # 0.299f

    int-to-float v7, v7

    mul-float v7, v7, v13

    const v13, 0x3f1645a2    # 0.587f

    int-to-float v12, v12

    mul-float v12, v12, v13

    add-float/2addr v7, v12

    const v12, 0x3de978d5    # 0.114f

    int-to-float v6, v6

    mul-float v6, v6, v12

    add-float/2addr v7, v6

    .line 168
    const/high16 v6, 0x43000000    # 128.0f

    sub-float/2addr v7, v6

    const v12, 0x3f970a3d    # 1.18f

    mul-float v7, v7, v12

    add-float/2addr v7, v6

    .line 169
    const/4 v6, 0x0

    cmpg-float v12, v7, v6

    if-gez v12, :cond_63

    const/4 v7, 0x0

    .line 170
    :cond_63
    const/high16 v6, 0x437f0000    # 255.0f

    cmpl-float v12, v7, v6

    if-lez v12, :cond_6b

    const/high16 v7, 0x437f0000    # 255.0f

    .line 171
    :cond_6b
    const/16 v12, 0xf

    int-to-float v13, v12

    mul-float v7, v7, v13

    div-float/2addr v7, v6

    .line 172
    sget-object v6, Lde/telekom/epub/ui/news/ImageLoader;->BAYER:[I

    and-int/lit8 v13, v4, 0x3

    add-int/2addr v13, v3

    aget v6, v6, v13

    int-to-float v6, v6

    const/high16 v13, 0x3f000000    # 0.5f

    add-float/2addr v6, v13

    const/high16 v13, 0x41800000    # 16.0f

    div-float/2addr v6, v13

    .line 173
    add-float/2addr v7, v6

    float-to-double v6, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    .line 174
    if-gez v6, :cond_89

    const/4 v6, 0x0

    .line 175
    :cond_89
    if-le v6, v12, :cond_8d

    const/16 v6, 0xf

    .line 176
    :cond_8d
    mul-int/lit16 v6, v6, 0xff

    div-int/2addr v6, v12

    .line 177
    const/high16 v7, -0x1000000

    shl-int/lit8 v12, v6, 0x10

    or-int/2addr v7, v12

    shl-int/lit8 v12, v6, 0x8

    or-int/2addr v7, v12

    or-int/2addr v6, v7

    aput v6, v11, v5

    .line 161
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 158
    :cond_9e
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 180
    :cond_a1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 181
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 182
    monitor-exit v10

    return-object p0

    .line 184
    :cond_b4
    sget-object p0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v9, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 185
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 186
    monitor-exit v10

    return-object p0

    .line 187
    :catchall_c7
    move-exception p0

    monitor-exit v10
    :try_end_c9
    .catchall {:try_start_d .. :try_end_c9} :catchall_c7

    goto :goto_cb

    :goto_ca
    throw p0

    :goto_cb
    goto :goto_ca
.end method

.method private static pruneCache(Ljava/io/File;)V
    .registers 10

    .line 214
    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 215
    :goto_8
    if-nez v0, :cond_b

    return-void

    .line 216
    :cond_b
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 217
    if-eqz v0, :cond_68

    array-length v1, v0

    const/16 v2, 0x28

    if-gt v1, v2, :cond_17

    goto :goto_68

    .line 218
    :cond_17
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 219
    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1f
    if-ge v5, v3, :cond_3d

    aget-object v6, v0, v5

    .line 220
    if-eqz v6, :cond_3a

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_3a

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "img_"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3a

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    :cond_3a
    add-int/lit8 v5, v5, 0x1

    goto :goto_1f

    .line 222
    :cond_3d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gt v0, v2, :cond_44

    return-void

    .line 223
    :cond_44
    new-instance v0, Lde/telekom/epub/ui/news/ImageLoader$3;

    invoke-direct {v0}, Lde/telekom/epub/ui/news/ImageLoader$3;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 232
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    .line 233
    nop

    :goto_52
    if-ge v4, v0, :cond_6a

    .line 234
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 235
    if-eqz v2, :cond_65

    invoke-virtual {v2, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_65

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_65
    .catchall {:try_start_4 .. :try_end_65} :catchall_69

    .line 233
    :cond_65
    add-int/lit8 v4, v4, 0x1

    goto :goto_52

    .line 217
    :cond_68
    :goto_68
    return-void

    .line 237
    :catchall_69
    move-exception p0

    :cond_6a
    nop

    .line 238
    return-void
.end method

.method private static savePng(Ljava/io/File;Landroid/graphics/Bitmap;)V
    .registers 6

    .line 191
    if-eqz p0, :cond_5c

    if-nez p1, :cond_5

    goto :goto_5c

    .line 192
    :cond_5
    nop

    .line 194
    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 195
    if-eqz v1, :cond_16

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_16

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 196
    :cond_16
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_2f

    .line 197
    :try_start_1b
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p1, v0, v2, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 198
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_2c

    .line 202
    nop

    .line 204
    :try_start_26
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    .line 205
    :goto_29
    goto :goto_4e

    :catchall_2a
    move-exception p1

    goto :goto_29

    .line 199
    :catchall_2c
    move-exception p1

    move-object v0, v1

    goto :goto_30

    :catchall_2f
    move-exception p1

    .line 200
    :goto_30
    :try_start_30
    const-string v1, "TOLINO_NEWS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "image cache write failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catchall {:try_start_30 .. :try_end_48} :catchall_52

    .line 202
    if-eqz v0, :cond_4e

    .line 204
    :try_start_4a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_2a

    goto :goto_29

    .line 208
    :cond_4e
    :goto_4e
    invoke-static {p0}, Lde/telekom/epub/ui/news/ImageLoader;->pruneCache(Ljava/io/File;)V

    .line 209
    return-void

    .line 202
    :catchall_52
    move-exception p0

    if-eqz v0, :cond_5b

    .line 204
    :try_start_55
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    .line 205
    :goto_58
    goto :goto_5b

    :catchall_59
    move-exception p1

    goto :goto_58

    .line 207
    :cond_5b
    :goto_5b
    throw p0

    .line 191
    :cond_5c
    :goto_5c
    return-void
.end method
