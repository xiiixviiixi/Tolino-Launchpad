.class Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;
.super Landroid/os/AsyncTask;
.source "ViewerGestureListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/listeners/ViewerGestureListener;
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
.field isRunning:Z

.field final synthetic this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)V
    .locals 0

    .line 320
    iput-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x1

    .line 322
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->isRunning:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;)V
    .locals 0

    .line 320
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 320
    check-cast p1, [Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;
    .locals 4

    .line 332
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 333
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 335
    :goto_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->isRunning:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 337
    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-static {v2}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$400(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->FASTPAGETURN:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {v2, v1, v3}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->nextPartOfPageRight(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_1

    .line 339
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-static {v2}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$400(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->FASTPAGETURN:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {v2, v1, v3}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->previousPartOfPageLeft(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    :goto_1
    const-wide/16 v1, 0xc8

    .line 342
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 344
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->isRunning:Z

    .line 345
    sget-object v2, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->LOG_TAG:Ljava/lang/String;

    const-string v3, "fastpageturn async task"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 320
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 354
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 360
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x0

    .line 326
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->isRunning:Z

    return-void
.end method
