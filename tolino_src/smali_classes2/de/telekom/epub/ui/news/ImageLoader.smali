.class public final Lde/telekom/epub/ui/news/ImageLoader;
.super Ljava/lang/Object;
.source "ImageLoader.java"


# static fields
.field private static final BAYER:[I

.field private static final CONTRAST:F = 1.18f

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

.field private static final TAG:Ljava/lang/String; = "TOLINO_NEWS"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 25
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_26

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->BAYER:[I

    .line 32
    new-instance v0, Lde/telekom/epub/ui/news/ImageLoader$1;

    const/high16 v1, 0x400000

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/news/ImageLoader$1;-><init>(I)V

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MEM:Landroid/util/LruCache;

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MAIN:Landroid/os/Handler;

    .line 40
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/ImageLoader;->EXEC:Ljava/util/concurrent/ExecutorService;

    return-void

    nop

    :array_26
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

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 3

    .line 21
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/news/ImageLoader;->loadBitmap(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/util/LruCache;
    .registers 1

    .line 21
    sget-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MEM:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 21
    sget-object v0, Lde/telekom/epub/ui/news/ImageLoader;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/ImageView;)V
    .registers 12

    .line 46
    if-nez p3, :cond_3

    return-void

    .line 47
    :cond_3
    const/4 v0, 0x0

    if-eqz p1, :cond_4b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_d

    goto :goto_4b

    .line 52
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

    .line 53
    invoke-virtual {p3, v6}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 54
    sget-object v1, Lde/telekom/epub/ui/news/ImageLoader;->MEM:Landroid/util/LruCache;

    invoke-virtual {v1, v6}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 55
    if-eqz v1, :cond_35

    .line 56
    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 57
    return-void

    .line 59
    :cond_35
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 60
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 61
    sget-object p0, Lde/telekom/epub/ui/news/ImageLoader;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lde/telekom/epub/ui/news/ImageLoader$2;

    move-object v2, v0

    move-object v4, p1

    move v5, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/news/ImageLoader$2;-><init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 82
    return-void

    .line 48
    :cond_4b
    :goto_4b
    const-string p0, ""

    invoke-virtual {p3, p0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 49
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 50
    return-void
.end method

.method private static loadBitmap(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 11

    .line 85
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

    .line 86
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

    .line 87
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_54

    .line 88
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 89
    if-eqz p0, :cond_54

    return-object p0

    .line 92
    :cond_54
    nop

    .line 94
    const/high16 p0, 0x400000

    const/4 v1, 0x0

    :try_start_58
    invoke-static {p1, p0}, Lde/telekom/epub/ui/news/NewsHttp;->fetch(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_5c
    .catchall {:try_start_58 .. :try_end_5c} :catchall_ef

    .line 98
    nop

    .line 99
    if-eqz p0, :cond_ee

    array-length p1, p0

    if-nez p1, :cond_64

    goto/16 :goto_ee

    .line 101
    :cond_64
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 102
    const/4 v3, 0x1

    iput-boolean v3, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 103
    array-length v4, p0

    const/4 v5, 0x0

    invoke-static {p0, v5, v4, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 104
    iget v4, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v4, :cond_ed

    iget v4, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v4, :cond_7b

    goto/16 :goto_ed

    .line 106
    :cond_7b
    const/4 v4, 0x1

    .line 107
    :goto_7c
    iget v6, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v6, v4

    mul-int/lit8 v7, p2, 0x2

    if-le v6, v7, :cond_86

    mul-int/lit8 v4, v4, 0x2

    goto :goto_7c

    .line 108
    :cond_86
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 109
    iput v4, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 110
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v4, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 111
    array-length v4, p0

    invoke-static {p0, v5, v4, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 112
    if-nez p0, :cond_99

    return-object v1

    .line 114
    :cond_99
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-le p1, p2, :cond_dd

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-lez p1, :cond_dd

    .line 115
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

    .line 117
    :try_start_bb
    invoke-static {p0, p2, p1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 118
    if-eq p1, p0, :cond_c5

    .line 119
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_c4
    .catchall {:try_start_bb .. :try_end_c4} :catchall_c6

    .line 120
    move-object p0, p1

    .line 124
    :cond_c5
    goto :goto_dd

    .line 122
    :catchall_c6
    move-exception p1

    .line 123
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

    .line 127
    :cond_dd
    :goto_dd
    invoke-static {p0}, Lde/telekom/epub/ui/news/ImageLoader;->process(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 128
    if-eq p1, p0, :cond_e9

    .line 130
    :try_start_e3
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_e6
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_e7

    .line 131
    :goto_e6
    goto :goto_e9

    :catchall_e7
    move-exception p0

    goto :goto_e6

    .line 133
    :cond_e9
    :goto_e9
    invoke-static {v2, p1}, Lde/telekom/epub/ui/news/ImageLoader;->savePng(Ljava/io/File;Landroid/graphics/Bitmap;)V

    .line 134
    return-object p1

    .line 104
    :cond_ed
    :goto_ed
    return-object v1

    .line 99
    :cond_ee
    :goto_ee
    return-object v1

    .line 95
    :catchall_ef
    move-exception p0

    .line 96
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

    .line 97
    return-object v1
.end method

.method private static process(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 13

    .line 139
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 140
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 141
    mul-int v0, v8, v9

    new-array v10, v0, [I

    .line 142
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 143
    nop

    .line 144
    const/4 p0, 0x0

    const/4 v0, 0x0

    :goto_1a
    if-ge v0, v9, :cond_94

    .line 145
    mul-int v1, v0, v8

    .line 146
    and-int/lit8 v2, v0, 0x3

    mul-int/lit8 v2, v2, 0x4

    .line 147
    const/4 v3, 0x0

    :goto_23
    if-ge v3, v8, :cond_91

    .line 148
    add-int v4, v1, v3

    .line 149
    aget v5, v10, v4

    .line 150
    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    .line 151
    shr-int/lit8 v7, v5, 0x8

    and-int/lit16 v7, v7, 0xff

    .line 152
    and-int/lit16 v5, v5, 0xff

    .line 153
    const v11, 0x3e991687    # 0.299f

    int-to-float v6, v6

    mul-float v6, v6, v11

    const v11, 0x3f1645a2    # 0.587f

    int-to-float v7, v7

    mul-float v7, v7, v11

    add-float/2addr v6, v7

    const v7, 0x3de978d5    # 0.114f

    int-to-float v5, v5

    mul-float v5, v5, v7

    add-float/2addr v6, v5

    .line 154
    const/high16 v5, 0x43000000    # 128.0f

    sub-float/2addr v6, v5

    const v7, 0x3f970a3d    # 1.18f

    mul-float v6, v6, v7

    add-float/2addr v6, v5

    .line 155
    const/4 v5, 0x0

    cmpg-float v7, v6, v5

    if-gez v7, :cond_56

    const/4 v6, 0x0

    .line 156
    :cond_56
    const/high16 v5, 0x437f0000    # 255.0f

    cmpl-float v7, v6, v5

    if-lez v7, :cond_5e

    const/high16 v6, 0x437f0000    # 255.0f

    .line 157
    :cond_5e
    const/16 v7, 0xf

    int-to-float v11, v7

    mul-float v6, v6, v11

    div-float/2addr v6, v5

    .line 158
    sget-object v5, Lde/telekom/epub/ui/news/ImageLoader;->BAYER:[I

    and-int/lit8 v11, v3, 0x3

    add-int/2addr v11, v2

    aget v5, v5, v11

    int-to-float v5, v5

    const/high16 v11, 0x3f000000    # 0.5f

    add-float/2addr v5, v11

    const/high16 v11, 0x41800000    # 16.0f

    div-float/2addr v5, v11

    .line 159
    add-float/2addr v6, v5

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 160
    if-gez v5, :cond_7c

    const/4 v5, 0x0

    .line 161
    :cond_7c
    if-le v5, v7, :cond_80

    const/16 v5, 0xf

    .line 162
    :cond_80
    mul-int/lit16 v5, v5, 0xff

    div-int/2addr v5, v7

    .line 163
    const/high16 v6, -0x1000000

    shl-int/lit8 v7, v5, 0x10

    or-int/2addr v6, v7

    shl-int/lit8 v7, v5, 0x8

    or-int/2addr v6, v7

    or-int/2addr v5, v6

    aput v5, v10, v4

    .line 147
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 144
    :cond_91
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 166
    :cond_94
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v9, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 167
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 168
    return-object p0
.end method

.method private static savePng(Ljava/io/File;Landroid/graphics/Bitmap;)V
    .registers 5

    .line 172
    if-eqz p0, :cond_59

    if-nez p1, :cond_5

    goto :goto_59

    .line 173
    :cond_5
    nop

    .line 175
    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 176
    if-eqz v1, :cond_16

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_16

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 177
    :cond_16
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_2f

    .line 178
    :try_start_1b
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x64

    invoke-virtual {p1, p0, v0, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 179
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_2c

    .line 183
    nop

    .line 185
    :try_start_26
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    .line 186
    :goto_29
    goto :goto_4e

    :catchall_2a
    move-exception p0

    goto :goto_29

    .line 180
    :catchall_2c
    move-exception p0

    move-object v0, v1

    goto :goto_30

    :catchall_2f
    move-exception p0

    .line 181
    :goto_30
    :try_start_30
    const-string p1, "TOLINO_NEWS"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "image cache write failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catchall {:try_start_30 .. :try_end_48} :catchall_4f

    .line 183
    if-eqz v0, :cond_4e

    .line 185
    :try_start_4a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_2a

    goto :goto_29

    .line 189
    :cond_4e
    :goto_4e
    return-void

    .line 183
    :catchall_4f
    move-exception p0

    if-eqz v0, :cond_58

    .line 185
    :try_start_52
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    .line 186
    :goto_55
    goto :goto_58

    :catchall_56
    move-exception p1

    goto :goto_55

    .line 188
    :cond_58
    :goto_58
    throw p0

    .line 172
    :cond_59
    :goto_59
    return-void
.end method
