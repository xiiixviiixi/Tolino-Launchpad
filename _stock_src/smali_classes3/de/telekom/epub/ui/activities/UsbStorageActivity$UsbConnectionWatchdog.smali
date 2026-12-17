.class Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;
.super Ljava/lang/Object;
.source "UsbStorageActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/UsbStorageActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UsbConnectionWatchdog"
.end annotation


# static fields
.field private static final INTERVAL:I = 0x3e8


# instance fields
.field private isStarted:Z

.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerTask:Ljava/lang/Runnable;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 192
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->isStarted:Z

    .line 193
    new-instance p1, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;-><init>(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->mHandlerTask:Ljava/lang/Runnable;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;Lde/telekom/epub/ui/activities/UsbStorageActivity$1;)V
    .locals 0

    .line 188
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;-><init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)V
    .locals 0

    .line 188
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->checkUsbConnection()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)Z
    .locals 0

    .line 188
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->isStarted:Z

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)Ljava/lang/Runnable;
    .locals 0

    .line 188
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->mHandlerTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)Landroid/os/Handler;
    .locals 0

    .line 188
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private checkUsbConnection()V
    .locals 3

    .line 206
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UsbUtils;->isCharging(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 208
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$600(Lde/telekom/epub/ui/activities/UsbStorageActivity;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "checkUsbConnection: device stopped charging"

    .line 209
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 210
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    const/16 v2, 0x3e8

    invoke-static {v1, v0, v2}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$100(Lde/telekom/epub/ui/activities/UsbStorageActivity;ZI)V

    :cond_0
    return-void
.end method


# virtual methods
.method start()V
    .locals 1

    .line 217
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->isStarted:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 218
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->isStarted:Z

    .line 219
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->mHandlerTask:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method stop()V
    .locals 2

    .line 225
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->isStarted:Z

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->mHandlerTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 227
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->isStarted:Z

    :cond_0
    return-void
.end method
