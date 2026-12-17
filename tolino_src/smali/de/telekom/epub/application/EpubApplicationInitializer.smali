.class public Lde/telekom/epub/application/EpubApplicationInitializer;
.super Ljava/lang/Object;
.source "EpubApplicationInitializer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static instance:Lde/telekom/epub/application/EpubApplicationInitializer;


# instance fields
.field private initialized:Z

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;",
            ">;"
        }
    .end annotation
.end field

.field private final storageMountMonitor:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 59
    const-class v0, Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/application/EpubApplicationInitializer;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->storageMountMonitor:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 74
    iput-boolean v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->initialized:Z

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->listeners:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 45
    sget-object v0, Lde/telekom/epub/application/EpubApplicationInitializer;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/application/EpubApplicationInitializer;)Ljava/lang/Object;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->storageMountMonitor:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/application/EpubApplicationInitializer;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/application/EpubApplicationInitializer;->loadReadiumHyphenDictsAssetsIfNecessary()V

    return-void
.end method

.method static synthetic access$302(Lde/telekom/epub/application/EpubApplicationInitializer;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->initialized:Z

    return p1
.end method

.method public static declared-synchronized getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;
    .locals 2

    const-class v0, Lde/telekom/epub/application/EpubApplicationInitializer;

    monitor-enter v0

    .line 67
    :try_start_0
    sget-object v1, Lde/telekom/epub/application/EpubApplicationInitializer;->instance:Lde/telekom/epub/application/EpubApplicationInitializer;

    if-nez v1, :cond_0

    .line 68
    new-instance v1, Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-direct {v1}, Lde/telekom/epub/application/EpubApplicationInitializer;-><init>()V

    sput-object v1, Lde/telekom/epub/application/EpubApplicationInitializer;->instance:Lde/telekom/epub/application/EpubApplicationInitializer;

    .line 70
    :cond_0
    sget-object v1, Lde/telekom/epub/application/EpubApplicationInitializer;->instance:Lde/telekom/epub/application/EpubApplicationInitializer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private loadAssetReadiumHyphenDict(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->FILE_HYPHENATORPATTERNDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 265
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 266
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 268
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hyphenator/patterns/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 270
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    .line 271
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 272
    sget-object v0, Lde/telekom/epub/application/EpubApplicationInitializer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "copying hyphenator pattern to: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    :cond_0
    invoke-static {p1, v1}, Lde/telekom/epub/utils/Utils;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 276
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "failed copying hyphenator patterns for Readium"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 280
    :cond_2
    :goto_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 281
    throw v0
.end method

.method private loadReadiumHyphenDictsAssetsIfNecessary()V
    .locals 4

    .line 245
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_1

    .line 246
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 248
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 249
    sget-object v1, Lde/telekom/epub/application/EpubApplicationInitializer;->TAG:Ljava/lang/String;

    const-string v2, "copying hyphenator patterns..."

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_0
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->FILE_HYPHENATORPATTERNDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    const-string v1, "hyphenator/patterns"

    .line 252
    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 253
    invoke-direct {p0, v3}, Lde/telekom/epub/application/EpubApplicationInitializer;->loadAssetReadiumHyphenDict(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 256
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 257
    sget-object v1, Lde/telekom/epub/application/EpubApplicationInitializer;->TAG:Ljava/lang/String;

    const-string v2, "failed copying hyphenator patterns"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method


# virtual methods
.method public addListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public initAsync(Landroid/content/Context;)V
    .locals 2

    .line 98
    sget-object v0, Lde/telekom/epub/application/EpubApplicationInitializer;->TAG:Ljava/lang/String;

    const-string v1, "initializing"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/application/EpubApplicationInitializer$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/application/EpubApplicationInitializer$1;-><init>(Lde/telekom/epub/application/EpubApplicationInitializer;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 217
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public isInitialized()Z
    .locals 1

    .line 222
    iget-boolean v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->initialized:Z

    return v0
.end method

.method public notifyListeners()V
    .locals 3

    .line 227
    iget-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->listeners:Ljava/util/List;

    monitor-enter v0

    const/4 v1, 0x1

    .line 228
    :try_start_0
    sput-boolean v1, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    .line 229
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    .line 230
    invoke-interface {v2}, Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;->onInitialized()V

    goto :goto_0

    .line 232
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public release()V
    .locals 1

    .line 237
    iget-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 238
    iput-boolean v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->initialized:Z

    return-void
.end method

.method public removeListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V
    .locals 1

    .line 88
    iget-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
