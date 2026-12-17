.class Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;
.super Landroid/os/AsyncTask;
.source "PageDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/drawable/PageDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PrerenderAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Boolean;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/drawable/PageDrawable;

.field use_A2_refresh:Z


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/drawable/PageDrawable;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->this$0:Lde/telekom/epub/ui/drawable/PageDrawable;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 135
    iput-boolean p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->use_A2_refresh:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/drawable/PageDrawable;Lde/telekom/epub/ui/drawable/PageDrawable$1;)V
    .locals 0

    .line 133
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;-><init>(Lde/telekom/epub/ui/drawable/PageDrawable;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 133
    check-cast p1, [Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;
    .locals 2

    .line 145
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 147
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->use_A2_refresh:Z

    .line 148
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->this$0:Lde/telekom/epub/ui/drawable/PageDrawable;

    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->prepareTiles()V

    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 133
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 156
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->this$0:Lde/telekom/epub/ui/drawable/PageDrawable;

    invoke-static {p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->access$000(Lde/telekom/epub/ui/drawable/PageDrawable;)Lde/telekom/epub/ui/listeners/PageRenderingFinished;

    move-result-object p1

    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->use_A2_refresh:Z

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/listeners/PageRenderingFinished;->preparation_finished(Z)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    return-void
.end method
