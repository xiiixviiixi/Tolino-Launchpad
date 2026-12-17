.class Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;
.super Landroid/os/AsyncTask;
.source "CachePersistance.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/cache/persistence/CachePersistance;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ImageLoaderAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Landroid/util/Pair<",
        "Lde/telekom/epub/reader/model/Pagination;",
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Void;",
        "Landroid/util/Pair<",
        "Lde/telekom/epub/reader/model/Pagination;",
        "Landroid/graphics/Bitmap;",
        ">;>;"
    }
.end annotation


# instance fields
.field callback:Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V
    .locals 0

    .line 192
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 193
    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->callback:Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;

    return-void
.end method

.method private getImage(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 212
    :try_start_0
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 214
    invoke-virtual {p1}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method


# virtual methods
.method protected doInBackground([Landroid/util/Pair;)Landroid/util/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 198
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 199
    aget-object v1, p1, v0

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    .line 200
    aget-object p1, p1, v0

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 201
    new-instance v0, Landroid/util/Pair;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->getImage(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 188
    check-cast p1, [Landroid/util/Pair;

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->doInBackground([Landroid/util/Pair;)Landroid/util/Pair;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Landroid/util/Pair;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->callback:Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    iget-object v2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-interface {v0, v1, v2, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;->onNewCacheItemFromSdCard(ILde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 188
    check-cast p1, Landroid/util/Pair;

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->onPostExecute(Landroid/util/Pair;)V

    return-void
.end method
