.class Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;
.super Ljava/lang/Object;
.source "ContentGridAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/ContentGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImageCoverOnClickListener"
.end annotation


# instance fields
.field deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field parent:Landroid/view/ViewGroup;

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/ContentGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 61
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->parent:Landroid/view/ViewGroup;

    return-void
.end method

.method private onClickOnItemInDeleteMode(Landroid/view/View;)V
    .locals 5

    .line 66
    check-cast p1, Lde/telekom/epub/ui/views/GridCoverImageView;

    .line 67
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->isChecked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    .line 68
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->isChecked()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    goto :goto_1

    .line 80
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result v0

    if-le v0, v2, :cond_1

    .line 81
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 82
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v3

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$000(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Z

    move-result v0

    .line 81
    invoke-static {v3, v4, v0}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object v0

    .line 83
    iget-object v3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v3}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 85
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Ljava/util/List;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    :goto_0
    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setChecked(I)V

    goto :goto_3

    .line 70
    :cond_2
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result v0

    if-le v0, v2, :cond_3

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 72
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v3

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$000(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Z

    move-result v0

    .line 71
    invoke-static {v3, v4, v0}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object v0

    .line 73
    iget-object v3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v3}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 75
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Ljava/util/List;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 77
    :goto_2
    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->setChecked(I)V

    .line 90
    :goto_3
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->invalidate()V

    .line 92
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Landroid/app/Activity;

    move-result-object p1

    instance-of p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    if-eqz p1, :cond_5

    .line 93
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->getSelectedDeliverables()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$300(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)I

    move-result v0

    if-ge p1, v0, :cond_4

    .line 94
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->checkSelectAllCheckBox(Z)V

    goto :goto_4

    .line 96
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->checkSelectAllCheckBox(Z)V

    .line 100
    :cond_5
    :goto_4
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->setReadyButtonEnableState()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 106
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 107
    invoke-static {}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ImageCoverOnClickListener.onClick("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->parent:Landroid/view/ViewGroup;

    instance-of v1, v0, Lde/telekom/epub/ui/views/PagingView;

    if-eqz v1, :cond_1

    .line 110
    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 114
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode()Z

    move-result v0

    if-eqz v0, :cond_2

    instance-of v0, p1, Lde/telekom/epub/ui/views/GridCoverImageView;

    if-eqz v0, :cond_2

    .line 115
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->onClickOnItemInDeleteMode(Landroid/view/View;)V

    goto :goto_0

    .line 117
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 118
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->openContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_3
    :goto_0
    return-void
.end method
