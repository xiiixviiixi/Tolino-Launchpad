.class Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;
.super Ljava/lang/Object;
.source "ContentGridAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initArchiveFunction(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$isDeleteMode:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/ContentGridAdapter;ZLde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 389
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    iput-boolean p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->val$isDeleteMode:Z

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 394
    iget-boolean p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->val$isDeleteMode:Z

    if-eqz p1, :cond_2

    .line 395
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 396
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v0

    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$000(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Z

    move-result p1

    .line 395
    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object p1

    .line 397
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 398
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 399
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 400
    iget-object v3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v3}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 401
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 404
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 405
    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 407
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 408
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-boolean v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;->val$isDeleteMode:Z

    invoke-virtual {v0, v1, v2, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->startArchiveFor(Lde/telekom/epub/business/beans/BeanDeliverable;Z[Ljava/lang/String;)V

    :cond_3
    return-void
.end method
