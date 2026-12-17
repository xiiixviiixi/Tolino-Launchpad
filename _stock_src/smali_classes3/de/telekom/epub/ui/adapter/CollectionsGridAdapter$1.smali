.class Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;
.super Ljava/lang/Object;
.source "CollectionsGridAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

.field final synthetic val$collection:Lde/telekom/epub/business/beans/BeanCollections;

.field final synthetic val$parent:Landroid/view/ViewGroup;

.field final synthetic val$viewHolder:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanCollections;Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;)V
    .locals 0

    .line 317
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$parent:Landroid/view/ViewGroup;

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$collection:Lde/telekom/epub/business/beans/BeanCollections;

    iput-object p4, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 320
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->access$300(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 321
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$parent:Landroid/view/ViewGroup;

    instance-of v0, p1, Lde/telekom/epub/ui/views/PagingView;

    if-eqz v0, :cond_0

    .line 322
    check-cast p1, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 324
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->access$300(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isPickMode()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->access$300(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 327
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->access$300(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 328
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$collection:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->access$500(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;Lde/telekom/epub/business/beans/BeanCollections;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 330
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    goto :goto_1

    .line 332
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    goto :goto_1

    .line 325
    :cond_3
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->access$400(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;->val$collection:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;->onCollectionSelected(Lde/telekom/epub/business/beans/BeanCollections;)V

    :cond_4
    :goto_1
    return-void
.end method
