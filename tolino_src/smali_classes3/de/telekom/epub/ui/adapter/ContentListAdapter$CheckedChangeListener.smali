.class Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;
.super Ljava/lang/Object;
.source "ContentListAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/ContentListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CheckedChangeListener"
.end annotation


# instance fields
.field deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/adapter/ContentListAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    .line 66
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result p1

    if-le p1, v0, :cond_0

    .line 67
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 68
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide p1

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$000(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Z

    move-result v1

    .line 67
    invoke-static {p1, p2, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object p1

    .line 69
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 71
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 74
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result p1

    if-le p1, v0, :cond_2

    .line 75
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 76
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide p1

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$000(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Z

    move-result v1

    .line 75
    invoke-static {p1, p2, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object p1

    .line 77
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 79
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 83
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Landroid/app/Activity;

    move-result-object p1

    instance-of p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    if-eqz p1, :cond_4

    .line 84
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->getSelectedDeliverables()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$300(Lde/telekom/epub/ui/adapter/ContentListAdapter;)I

    move-result p2

    if-ge p1, p2, :cond_3

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->checkSelectAllCheckBox(Z)V

    goto :goto_1

    .line 87
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->checkSelectAllCheckBox(Z)V

    .line 90
    :cond_4
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$200(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->setReadyButtonEnableState()V

    :cond_5
    return-void
.end method
