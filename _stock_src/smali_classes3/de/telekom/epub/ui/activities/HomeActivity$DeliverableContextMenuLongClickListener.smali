.class Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeliverableContextMenuLongClickListener"
.end annotation


# instance fields
.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object p2, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 117
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 118
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->setDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 119
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HomeActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
