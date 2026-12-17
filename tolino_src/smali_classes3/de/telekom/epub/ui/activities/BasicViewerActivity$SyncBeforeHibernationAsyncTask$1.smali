.class Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;)V
    .locals 0

    .line 3554
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 3558
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->releaseWakeLock()V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    .line 3559
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    const-string v0, "syncAsyncTask BusinessServiceListener failed and releases wake lock without sync <----> with thread %s"

    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    .line 3564
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 3565
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "syncAsyncTask BusinessServiceListener is finished successfully and starts sync <----> with thread %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
