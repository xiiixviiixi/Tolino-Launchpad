.class Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;
.super Landroid/os/AsyncTask;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FastpageturnAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Boolean;",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)V
    .locals 0

    .line 480
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 480
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 480
    check-cast p1, [Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;
    .locals 5

    .line 483
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 484
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 485
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getEpubView()Lde/telekom/epub/ui/views/EpubView;

    move-result-object v1

    .line 486
    :goto_0
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->isInFastTurnGestureRunning()Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz p1, :cond_0

    .line 488
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->nextPage()Z

    goto :goto_1

    .line 490
    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->previousPage()Z

    .line 492
    :goto_1
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->refresh()V

    .line 494
    :try_start_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->access$1600(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 496
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/EpubView;->setInFastTurnGestureRunning(Z)V

    new-array v3, v0, [Ljava/lang/Object;

    const-string v4, "fastpageturn async task"

    .line 497
    invoke-static {v2, v4, v3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 480
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 506
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 512
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 513
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setInFastTurnGestureRunning(Z)V

    .line 514
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$600(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 515
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/EpubView;->setStartLocationAndPage(Ljava/lang/String;I)V

    .line 516
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$602(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 518
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 519
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->startFastPageTurn()V

    :cond_1
    return-void
.end method
