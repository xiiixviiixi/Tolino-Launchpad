.class Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReleaseWakelockListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 3528
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 3528
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "ReleaseWakelockListener failed "

    .line 3532
    invoke-static {p1, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3533
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->releaseWakeLock()V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    .line 3534
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    const-string v0, "ReleaseWakelockListener failed and releases wake lock <---->  with thread %s"

    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    .line 3541
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->releaseWakeLock()V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 3542
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "ReleaseWakelockListener finished successfully and releases wake lock <----> with thread: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
