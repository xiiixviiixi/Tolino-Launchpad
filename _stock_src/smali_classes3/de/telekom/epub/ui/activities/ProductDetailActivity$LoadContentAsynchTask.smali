.class Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;
.super Landroid/os/AsyncTask;
.source "ProductDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ProductDetailActivity;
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
.field private startElementNumber:I

.field final synthetic this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;Lde/telekom/epub/ui/activities/ProductDetailActivity$1;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 49
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/util/List;
    .locals 11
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

    .line 56
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 58
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$000(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-wide/16 v3, -0x1

    if-eqz p1, :cond_0

    .line 59
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$100(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$200(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z

    move-result v5

    invoke-static {p1, v2, v5}, Lde/telekom/epub/business/DataFacade;->getSkotiDeliverables(Lde/telekom/epub/utils/OrderBy;IZ)Ljava/util/List;

    move-result-object p1

    goto/16 :goto_0

    .line 61
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$300(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-eqz p1, :cond_2

    .line 62
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$400(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$400(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 63
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$400(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthors(Ljava/util/List;ILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    goto/16 :goto_0

    .line 65
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$300(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    invoke-static {v5, v6, v1, p1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthor(JILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 67
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$500(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-eqz p1, :cond_4

    .line 68
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$600(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-lez p1, :cond_3

    .line 69
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$500(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$600(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v7

    const/4 v9, 0x1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    .line 70
    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$200(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z

    move-result v10

    .line 69
    invoke-static/range {v5 .. v10}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishingInCollection(JJZZ)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 72
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$500(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$200(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z

    move-result p1

    invoke-static {v5, v6, p1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 75
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$600(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-lez p1, :cond_5

    .line 76
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$600(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$100(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    invoke-static {v5, v6, v0, p1, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 78
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$100(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$200(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z

    move-result v5

    invoke-static {p1, v2, v5, v0}, Lde/telekom/epub/business/DataFacade;->getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;

    move-result-object p1

    .line 82
    :goto_0
    iput v1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->startElementNumber:I

    .line 83
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$700(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_7

    .line 84
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 85
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$700(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-nez v6, :cond_6

    goto :goto_2

    .line 88
    :cond_6
    iget v2, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->startElementNumber:I

    add-int/2addr v2, v0

    iput v2, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->startElementNumber:I

    goto :goto_1

    :cond_7
    :goto_2
    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$802(Lde/telekom/epub/ui/activities/ProductDetailActivity;Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    .line 99
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 49
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->onPostExecute(Ljava/util/List;)V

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

    .line 105
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$900(Lde/telekom/epub/ui/activities/ProductDetailActivity;Ljava/util/List;)V

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$1000(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showGotoPageButton()V

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$1000(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->startElementNumber:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->gotoElement(I)V

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$802(Lde/telekom/epub/ui/activities/ProductDetailActivity;Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    .line 109
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
