.class Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;
.super Landroid/os/AsyncTask;
.source "ContentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AddOrRemoveCollectionsToFinishedReadingsAsynchTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private final addToCollection:Z

.field private final deliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private shouldProgressBeShown:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 117
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->shouldProgressBeShown:Z

    .line 124
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->addToCollection:Z

    .line 125
    iput-object p3, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->deliverables:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 112
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 130
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 131
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->addToCollection:Z

    if-eqz p1, :cond_0

    .line 132
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->deliverables:Ljava/util/List;

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollectionFinishedReadings(Ljava/util/List;)Z

    goto :goto_0

    .line 134
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->deliverables:Ljava/util/List;

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollectionFinishedReadings(Ljava/util/List;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 112
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 150
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 151
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 152
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->shouldProgressBeShown:Z

    if-eqz p1, :cond_0

    .line 153
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ContentActivity;->hideProgressDialog()V

    .line 155
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ContentActivity;->refreshContentList()V

    .line 156
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->leaveSelectionMode(Z)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 141
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 142
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->deliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x1e

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    .line 143
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->shouldProgressBeShown:Z

    .line 144
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/activities/ContentActivity;->showProgressDialog(ZZ)V

    :cond_0
    return-void
.end method
