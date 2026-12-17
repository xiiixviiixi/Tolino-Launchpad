.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuOnPagingViewItemLongClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V
    .locals 0

    .line 300
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onItemLongClick("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x0

    new-array p5, p4, [Ljava/lang/Object;

    invoke-static {p1, p5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 305
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isSelectionMode()Z

    move-result p1

    if-nez p1, :cond_1

    .line 306
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->hideProgressDialog()V

    .line 308
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->getItem(I)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p1

    .line 309
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result p3

    if-nez p3, :cond_0

    .line 310
    iget-object p3, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-object p3, p3, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast p3, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-virtual {p3, p1, p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->showContextMenuForCollection(Lde/telekom/epub/business/beans/BeanCollections;Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    return p4
.end method
