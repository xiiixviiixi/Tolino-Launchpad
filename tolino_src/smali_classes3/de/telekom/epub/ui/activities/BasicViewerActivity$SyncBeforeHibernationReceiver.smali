.class final Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SyncBeforeHibernationReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 3582
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 3582
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const/4 p1, 0x1

    new-array v0, p1, [Ljava/lang/Object;

    .line 3585
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncing:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "isSyncing %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3586
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ACTION_SLEEP_MODE_START"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 3588
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setWakeLock()V

    new-array p1, p1, [Ljava/lang/Object;

    .line 3589
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v2

    const-string p2, "syncAsyncTask set wake lock <----> with thread %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3591
    new-instance p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    new-array p2, v2, [Ljava/lang/Void;

    .line 3592
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method
