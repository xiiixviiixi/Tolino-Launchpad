.class public final Lde/telekom/epub/utils/storage/StorageStateManager;
.super Ljava/lang/Object;
.source "StorageStateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/storage/StorageStateManager$Storage;,
        Lde/telekom/epub/utils/storage/StorageStateManager$MountProxyStorageEventListener;
    }
.end annotation


# static fields
.field private static final DEBUG_STATES:Z

.field private static final LOG_TAG:Ljava/lang/String; = "StorageStateManager"

.field public static final MEDIA_BAD_REMOVAL:Ljava/lang/String; = "bad_removal"

.field public static final MEDIA_CHECKING:Ljava/lang/String; = "checking"

.field public static final MEDIA_MOUNTED:Ljava/lang/String; = "mounted"

.field public static final MEDIA_MOUNTED_READ_ONLY:Ljava/lang/String; = "mounted_ro"

.field public static final MEDIA_NOFS:Ljava/lang/String; = "nofs"

.field public static final MEDIA_REMOVED:Ljava/lang/String; = "removed"

.field public static final MEDIA_SHARED:Ljava/lang/String; = "shared"

.field public static final MEDIA_UNDEFINED:Ljava/lang/String; = "undefined"

.field public static final MEDIA_UNMOUNTABLE:Ljava/lang/String; = "unmountable"

.field public static final MEDIA_UNMOUNTED:Ljava/lang/String; = "unmounted"

.field private static mContext:Landroid/content/Context;

.field static mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

.field private static mInstance:Lde/telekom/epub/utils/storage/StorageStateManager;

.field static mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

.field private static final reportStates:[Ljava/lang/String;


# instance fields
.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private final proxyStorageListener:Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 144
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    sput-boolean v0, Lde/telekom/epub/utils/storage/StorageStateManager;->DEBUG_STATES:Z

    const-string/jumbo v0, "shared"

    const-string v1, "mounted"

    .line 169
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->reportStates:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    new-instance v0, Lde/telekom/epub/utils/storage/StorageStateManager$MountProxyStorageEventListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/utils/storage/StorageStateManager$MountProxyStorageEventListener;-><init>(Lde/telekom/epub/utils/storage/StorageStateManager;Lde/telekom/epub/utils/storage/StorageStateManager$1;)V

    iput-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager;->proxyStorageListener:Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;

    .line 293
    sput-object p1, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    .line 294
    sget-boolean p1, Lde/telekom/epub/utils/storage/StorageStateManager;->DEBUG_STATES:Z

    if-eqz p1, :cond_0

    const-string p1, "StorageStateManager"

    const-string v0, "StorageStateManager: constructor"

    .line 295
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/utils/storage/StorageStateManager;->init()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lde/telekom/epub/utils/storage/StorageStateManager;->updateStorage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 24
    sget-boolean v0, Lde/telekom/epub/utils/storage/StorageStateManager;->DEBUG_STATES:Z

    return v0
.end method

.method static synthetic access$300(Lde/telekom/epub/utils/storage/StorageStateManager;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lde/telekom/epub/utils/storage/StorageStateManager;->handelEjectLun0()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/utils/storage/StorageStateManager;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lde/telekom/epub/utils/storage/StorageStateManager;->handelEjectLun1()V

    return-void
.end method

.method private static buildIntent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 175
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 176
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "internal"

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 177
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "external"

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 178
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getOldState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "oldInternal"

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 179
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getOldState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "oldExternal"

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 180
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->isReadOnly()Z

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "internalRO"

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 181
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->isReadOnly()Z

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "externalRO"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public static getExternalStorage()Lde/telekom/epub/utils/storage/StorageStateManager$Storage;
    .locals 1

    .line 188
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    return-object v0
.end method

.method public static declared-synchronized getInstance()Lde/telekom/epub/utils/storage/StorageStateManager;
    .locals 2

    const-class v0, Lde/telekom/epub/utils/storage/StorageStateManager;

    monitor-enter v0

    .line 193
    :try_start_0
    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mInstance:Lde/telekom/epub/utils/storage/StorageStateManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 194
    monitor-exit v0

    return-object v1

    .line 196
    :cond_0
    :try_start_1
    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mInstance:Lde/telekom/epub/utils/storage/StorageStateManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lde/telekom/epub/utils/storage/StorageStateManager;
    .locals 3

    const-class v0, Lde/telekom/epub/utils/storage/StorageStateManager;

    monitor-enter v0

    .line 201
    :try_start_0
    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mInstance:Lde/telekom/epub/utils/storage/StorageStateManager;

    if-nez v1, :cond_0

    const-string v1, "StorageStateManager"

    const-string v2, " context registered!"

    .line 202
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    new-instance v1, Lde/telekom/epub/utils/storage/StorageStateManager;

    invoke-direct {v1, p0}, Lde/telekom/epub/utils/storage/StorageStateManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mInstance:Lde/telekom/epub/utils/storage/StorageStateManager;

    goto :goto_0

    .line 204
    :cond_0
    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    if-eq v1, p0, :cond_1

    const-string p0, "StorageStateManager"

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "the context "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "is already registered!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x0

    .line 206
    monitor-exit v0

    return-object p0

    .line 208
    :cond_1
    :goto_0
    :try_start_1
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInstance:Lde/telekom/epub/utils/storage/StorageStateManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getInternalStorage()Lde/telekom/epub/utils/storage/StorageStateManager$Storage;
    .locals 1

    .line 213
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    return-object v0
.end method

.method static getStorageByName(Ljava/lang/String;)Lde/telekom/epub/utils/storage/StorageStateManager$Storage;
    .locals 1

    .line 218
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    return-object p0

    .line 220
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 221
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private handelEjectLun0()V
    .locals 3

    .line 303
    sget-boolean v0, Lde/telekom/epub/utils/storage/StorageStateManager;->DEBUG_STATES:Z

    if-eqz v0, :cond_0

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mInternalStorage.getState():"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  mExternalStorage.getState():"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StorageStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "shared"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "checking"

    if-eqz v0, :cond_1

    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 308
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lde/telekom/epub/utils/storage/StorageStateManager;->updateStorage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 312
    :cond_1
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    .line 313
    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 314
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lde/telekom/epub/utils/storage/StorageStateManager;->updateStorage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 318
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    .line 319
    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 320
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lde/telekom/epub/utils/storage/StorageStateManager;->updateStorage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private handelEjectLun1()V
    .locals 2

    .line 327
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "shared"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 328
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "checking"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/storage/StorageStateManager;->updateStorage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private init()V
    .locals 6

    .line 337
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string/jumbo v2, "undefined"

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 340
    :goto_0
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    .line 343
    :goto_1
    new-instance v2, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3, v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;-><init>(Lde/telekom/epub/utils/storage/StorageStateManager;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    .line 344
    new-instance v0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v2, v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;-><init>(Lde/telekom/epub/utils/storage/StorageStateManager;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    .line 347
    sget-boolean v0, Lde/telekom/epub/utils/storage/StorageStateManager;->DEBUG_STATES:Z

    const-string v1, "StorageStateManager"

    if-eqz v0, :cond_2

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "####### Intern: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    .line 349
    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\t Extern: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 348
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "storage"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    if-nez v0, :cond_3

    .line 354
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Failed to get StorageManager"

    .line 355
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 358
    :cond_3
    new-instance v2, Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    iget-object v3, p0, Lde/telekom/epub/utils/storage/StorageStateManager;->proxyStorageListener:Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;

    invoke-direct {v2, v0, v3}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;-><init>(Landroid/os/storage/StorageManager;Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;)V

    .line 360
    invoke-virtual {v2}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;->registerListener()V

    .line 361
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "ProxyStorageListener registered"

    .line 362
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :cond_4
    :goto_2
    invoke-direct {p0}, Lde/telekom/epub/utils/storage/StorageStateManager;->recheckInternalState()V

    return-void
.end method

.method public static isMounted()Z
    .locals 1

    .line 228
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->isMounted()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->isMounted()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static isShared()Z
    .locals 1

    .line 233
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->isShared()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->isShared()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private recheckInternalState()V
    .locals 2

    .line 372
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_0

    .line 373
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "undefined"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/storage/StorageStateManager;->updateStorage(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "StorageStateManager"

    const-string v1, "changing USB state due to non readable internal memory"

    .line 374
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private static sendUpdateIntentExtern()V
    .locals 2

    .line 238
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    const-string v0, "de.telekom.epub.action.STORAGE_CHANGE_EXTERN"

    .line 239
    invoke-static {v0}, Lde/telekom/epub/utils/storage/StorageStateManager;->buildIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 240
    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const-string v0, "StorageStateManager"

    const-string v1, "no Context given: not sending intent"

    .line 242
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static sendUpdateIntentIntern()V
    .locals 2

    .line 248
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    const-string v0, "de.telekom.epub.action.STORAGE_CHANGE_INTERN"

    .line 249
    invoke-static {v0}, Lde/telekom/epub/utils/storage/StorageStateManager;->buildIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 250
    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const-string v0, "StorageStateManager"

    const-string v1, "no Context given: not sending intent"

    .line 252
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static declared-synchronized updateStorage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-class v0, Lde/telekom/epub/utils/storage/StorageStateManager;

    monitor-enter v0

    :try_start_0
    const-string/jumbo v1, "undefined"

    .line 259
    sget-boolean v2, Lde/telekom/epub/utils/storage/StorageStateManager;->DEBUG_STATES:Z

    if-eqz v2, :cond_0

    const-string v2, "StorageStateManager"

    .line 260
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateStorage  with "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    :cond_0
    sget-object v2, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v2}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 263
    sget-object v3, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v3}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 264
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {p0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v1

    .line 265
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->setState(Ljava/lang/String;)V

    .line 266
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {p0, v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->setOldState(Ljava/lang/String;)V

    goto :goto_0

    .line 267
    :cond_1
    sget-object v3, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v3}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 268
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {p0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v1

    .line 269
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->setState(Ljava/lang/String;)V

    .line 270
    sget-object p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {p0, v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->setOldState(Ljava/lang/String;)V

    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 273
    :goto_1
    sget-object v3, Lde/telekom/epub/utils/storage/StorageStateManager;->reportStates:[Ljava/lang/String;

    array-length v3, v3

    if-ge p0, v3, :cond_7

    .line 274
    sget-object v3, Lde/telekom/epub/utils/storage/StorageStateManager;->reportStates:[Ljava/lang/String;

    aget-object v3, v3, p0

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v3, Lde/telekom/epub/utils/storage/StorageStateManager;->reportStates:[Ljava/lang/String;

    aget-object v3, v3, p0

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    sget-object v3, Lde/telekom/epub/utils/storage/StorageStateManager;->reportStates:[Ljava/lang/String;

    aget-object v3, v3, p0

    .line 275
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    sget-object v3, Lde/telekom/epub/utils/storage/StorageStateManager;->reportStates:[Ljava/lang/String;

    aget-object v3, v3, p0

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    :cond_4
    if-eqz v2, :cond_5

    .line 277
    invoke-static {}, Lde/telekom/epub/utils/storage/StorageStateManager;->sendUpdateIntentIntern()V

    goto :goto_2

    .line 279
    :cond_5
    invoke-static {}, Lde/telekom/epub/utils/storage/StorageStateManager;->sendUpdateIntentExtern()V

    :cond_6
    :goto_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 284
    :cond_7
    sget-boolean p0, Lde/telekom/epub/utils/storage/StorageStateManager;->DEBUG_STATES:Z

    if-eqz p0, :cond_8

    const-string p0, "StorageStateManager"

    .line 285
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "####### mInternalStorage "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    .line 286
    invoke-virtual {v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mInternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\t mExternalStorage "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mExternalStorage:Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    invoke-virtual {v1}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 285
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    :cond_8
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    goto :goto_4

    :goto_3
    throw p0

    :goto_4
    goto :goto_3
.end method


# virtual methods
.method public registerReceiver()V
    .locals 3

    .line 384
    new-instance v0, Lde/telekom/epub/utils/storage/StorageStateManager$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/storage/StorageStateManager$1;-><init>(Lde/telekom/epub/utils/storage/StorageStateManager;)V

    iput-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 398
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.hardware.usb.action.USB_HOST_EJECT_LUN0"

    .line 399
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.hardware.usb.action.USB_HOST_EJECT_LUN1"

    .line 400
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 401
    sget-object v1, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public unregisterReceiver()V
    .locals 2

    .line 409
    sget-object v0, Lde/telekom/epub/utils/storage/StorageStateManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/utils/storage/StorageStateManager;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
