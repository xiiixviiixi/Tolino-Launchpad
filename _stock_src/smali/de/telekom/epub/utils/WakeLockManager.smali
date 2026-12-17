.class public Lde/telekom/epub/utils/WakeLockManager;
.super Ljava/lang/Object;
.source "WakeLockManager.java"


# static fields
.field private static volatile instance:Lde/telekom/epub/utils/WakeLockManager;


# instance fields
.field private wakeLockFlag:I

.field private wakeLockTag:Ljava/lang/String;

.field private wakeLockTimeOut:J

.field private wakelock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v0, -0x1

    .line 16
    iput-wide v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTimeOut:J

    return-void
.end method

.method private acquireWakelock()V
    .locals 5

    .line 43
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 44
    iget v1, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockFlag:I

    iget-object v2, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTag:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    .line 45
    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 46
    iget-wide v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTimeOut:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 47
    iget-object v2, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    goto :goto_0

    .line 49
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    :goto_0
    return-void
.end method

.method public static getInstance()Lde/telekom/epub/utils/WakeLockManager;
    .locals 2

    .line 19
    sget-object v0, Lde/telekom/epub/utils/WakeLockManager;->instance:Lde/telekom/epub/utils/WakeLockManager;

    if-nez v0, :cond_0

    .line 20
    const-class v0, Lde/telekom/epub/utils/WakeLockManager;

    monitor-enter v0

    .line 21
    :try_start_0
    new-instance v1, Lde/telekom/epub/utils/WakeLockManager;

    invoke-direct {v1}, Lde/telekom/epub/utils/WakeLockManager;-><init>()V

    sput-object v1, Lde/telekom/epub/utils/WakeLockManager;->instance:Lde/telekom/epub/utils/WakeLockManager;

    .line 22
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 24
    :cond_0
    :goto_0
    sget-object v0, Lde/telekom/epub/utils/WakeLockManager;->instance:Lde/telekom/epub/utils/WakeLockManager;

    return-object v0
.end method


# virtual methods
.method public acquireWakelock(Ljava/lang/String;I)V
    .locals 2

    const-wide/16 v0, -0x1

    .line 30
    invoke-virtual {p0, p1, p2, v0, v1}, Lde/telekom/epub/utils/WakeLockManager;->acquireWakelock(Ljava/lang/String;IJ)V

    return-void
.end method

.method public acquireWakelock(Ljava/lang/String;IJ)V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 34
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "acquireWakelock: %s, %s, %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 35
    invoke-virtual {p0}, Lde/telekom/epub/utils/WakeLockManager;->releaseWakelock()V

    .line 36
    iput-object p1, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTag:Ljava/lang/String;

    .line 37
    iput p2, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockFlag:I

    .line 38
    iput-wide p3, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTimeOut:J

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/utils/WakeLockManager;->acquireWakelock()V

    return-void
.end method

.method public getLastAccessInformation()Ljava/lang/String;
    .locals 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Flag: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockFlag:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "Timeout: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTimeOut:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isWakeLockHeld()Z
    .locals 1

    .line 64
    iget-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public releaseWakelock()V
    .locals 3

    .line 54
    iget-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 55
    iget-object v2, p0, Lde/telekom/epub/utils/WakeLockManager;->wakeLockTag:Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v1, "releaseWakelock: %s, "

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 56
    iget-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lde/telekom/epub/utils/WakeLockManager;->wakelock:Landroid/os/PowerManager$WakeLock;

    :cond_1
    return-void
.end method
