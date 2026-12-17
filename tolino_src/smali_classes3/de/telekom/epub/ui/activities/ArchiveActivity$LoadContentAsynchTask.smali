.class Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;
.super Landroid/os/AsyncTask;
.source "ArchiveActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ArchiveActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadContentAsynchTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ArchiveActivity;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$1;)V
    .locals 0

    .line 128
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ArchiveActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 128
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 132
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 133
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$500(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 135
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$600(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    .line 137
    invoke-static {p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$500(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanPublishing;->getPrimaryKey()J

    move-result-wide v0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$600(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    const/4 v4, 0x1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    iget-boolean v5, p1, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentShowFinishedReadings:Z

    .line 136
    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishingInCollection(JJZZ)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 140
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$500(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanPublishing;->getPrimaryKey()J

    move-result-wide v0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentShowFinishedReadings:Z

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object p1

    :cond_1
    :goto_0
    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$702(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    .line 151
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 128
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$800(Lde/telekom/epub/ui/activities/ArchiveActivity;Ljava/util/List;)V

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$702(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    .line 159
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateSelectedItemsOnReload:Z

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateSelectedItemsOnReload:Z

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateSelectionToResumeBulkAction()Z

    .line 163
    :cond_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
