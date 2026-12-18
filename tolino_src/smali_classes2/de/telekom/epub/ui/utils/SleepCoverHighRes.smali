.class public Lde/telekom/epub/ui/utils/SleepCoverHighRes;
.super Ljava/lang/Object;
.source "SleepCoverHighRes.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static load(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;
    .locals 14

    :try_start_0
    if-eqz p0, :fail

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :fail

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :fail

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_ORIGINAL:Ljava/io/File;

    if-eqz v2, :fail

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :fail

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x1

    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v6, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v6, :fail

    if-lez v7, :fail

    const/16 v8, 0x300

    const/16 v9, 0x400

    if-gt v6, v8, :calc_scale

    if-gt v7, v9, :calc_scale

    goto :no_scale

    :calc_scale
    mul-int v10, v8, v7

    mul-int v11, v9, v6

    if-le v10, v11, :width_limited

    mul-int v8, v6, v9

    div-int v8, v8, v7

    goto :have_target

    :width_limited
    mul-int v9, v7, v8

    div-int v9, v9, v6

    goto :have_target

    :no_scale
    move v8, v6

    move v9, v7

    :have_target
    if-lez v8, :fail

    if-lez v9, :fail

    const/4 v10, 0x1

    :sample_loop
    mul-int/lit8 v11, v10, 0x2

    div-int v12, v6, v11

    if-lt v12, v8, :sample_done

    div-int v12, v7, v11

    if-lt v12, v9, :sample_done

    move v10, v11

    goto :sample_loop

    :sample_done
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput v10, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    sget-object v11, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v11, v4, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :fail

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    if-ne v6, v8, :scale

    if-ne v7, v9, :scale

    return-object v5

    :scale
    move-object v10, v5

    move v11, v8

    move v12, v9

    const/4 v13, 0x1

    invoke-static {v10, v11, v12, v13}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :return_original

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    move-object v5, v10

    :return_original
    return-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    :fail
    const/4 v0, 0x0

    return-object v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method
