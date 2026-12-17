.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CollectionSelectionListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 474
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V
    .locals 0

    .line 474
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    return-void
.end method


# virtual methods
.method public onCollectionSelected(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 7

    .line 477
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const-class v2, Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 479
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_STARTED_FROM_COLLECTION_OVERVIEW"

    const/4 v2, 0x1

    .line 480
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 481
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1500(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 484
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1600(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/dialog/TelekomToast;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 485
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1600(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/dialog/TelekomToast;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomToast;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 488
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1602(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/dialog/TelekomToast;)Lde/telekom/epub/ui/dialog/TelekomToast;

    .line 491
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 493
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const v0, 0x7f0e011f

    .line 494
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 493
    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1602(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/dialog/TelekomToast;)Lde/telekom/epub/ui/dialog/TelekomToast;

    return-void

    .line 497
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    .line 501
    :cond_3
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1700(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)J

    move-result-wide v5

    invoke-virtual {v1, v3, v4, v5, v6}, Lde/telekom/epub/persistence/db/DbHelper;->isDeliverableAlreadyInCollection(JJ)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 502
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const v0, 0x7f0e0120

    .line 503
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 502
    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1602(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/dialog/TelekomToast;)Lde/telekom/epub/ui/dialog/TelekomToast;

    return-void

    .line 507
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$1800(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_DELIVERABLES_MULTIPLE"

    .line 508
    invoke-virtual {v0, p1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 510
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v1, -0x1

    invoke-virtual {p1, v1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->setResult(ILandroid/content/Intent;)V

    .line 511
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->finish()V

    goto :goto_0

    .line 513
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isSelectionMode:Z

    if-nez p1, :cond_7

    .line 514
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startActivity(Landroid/content/Intent;)V

    :cond_7
    :goto_0
    return-void
.end method
