.class public Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ContextMenuOnPagingViewItemLongClickListener"
.end annotation


# instance fields
.field private final controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/controller/ControllerContentView;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 168
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onItemLongClick("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode()Z

    move-result p1

    if-nez p1, :cond_2

    .line 172
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideProgressDialog()V

    .line 174
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p4, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {p4}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/widget/BaseAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/business/beans/BeanDeliverable;

    check-cast p3, Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p3, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const p1, 0x7f080089

    .line 177
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 180
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast p2, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    iget-object p3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p3, p3, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2, p3, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    goto :goto_0

    .line 182
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast p1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    iget-object p3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p3, p3, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, p3, p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
