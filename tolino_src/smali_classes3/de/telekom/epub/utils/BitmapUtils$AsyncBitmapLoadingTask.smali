.class public Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;
.super Landroid/os/AsyncTask;
.source "BitmapUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/BitmapUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AsyncBitmapLoadingTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final filePath:Ljava/lang/String;

.field private final height:I

.field private final listener:Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;

.field private final width:I


# direct methods
.method public constructor <init>(Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;Ljava/lang/String;II)V
    .locals 0

    .line 92
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 93
    iput-object p1, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->listener:Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;

    .line 94
    iput-object p2, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->filePath:Ljava/lang/String;

    .line 95
    iput p3, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->width:I

    .line 96
    iput p4, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->height:I

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 107
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 111
    iget-object p1, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->filePath:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/utils/BitmapUtils;->hasInLocalCache(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 112
    iget-object p1, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->filePath:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/utils/BitmapUtils;->readFromLocalCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    .line 114
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->filePath:Ljava/lang/String;

    iget v0, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->width:I

    iget v1, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->height:I

    invoke-static {p1, v0, v1}, Lde/telekom/epub/utils/BitmapUtils;->getBitmapAdaptedToSize(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 115
    iget-object v0, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->filePath:Ljava/lang/String;

    invoke-static {p1, v0}, Lde/telekom/epub/utils/BitmapUtils;->storeInLocalCache(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    :goto_0
    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 85
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->doInBackground([Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 122
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 123
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/utils/BitmapUtils;->invertBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 125
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->listener:Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;

    invoke-interface {v0, p1}, Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;->onBitmapLoaded(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 85
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 101
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 102
    iget-object v0, p0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->listener:Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;

    const/16 v1, 0xa

    const/16 v2, 0xe

    const v3, -0x333334

    invoke-static {v1, v2, v3}, Lde/telekom/epub/utils/BitmapUtils;->getColorBitmap(III)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;->onShowLoadingPicture(Landroid/graphics/Bitmap;)V

    return-void
.end method
