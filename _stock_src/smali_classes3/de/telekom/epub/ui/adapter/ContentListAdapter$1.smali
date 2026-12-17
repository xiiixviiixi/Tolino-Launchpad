.class Lde/telekom/epub/ui/adapter/ContentListAdapter$1;
.super Ljava/lang/Object;
.source "ContentListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/ContentListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$parent:Landroid/view/ViewGroup;

.field final synthetic val$viewHolder:Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/ContentListAdapter;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V
    .locals 0

    .line 293
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->val$parent:Landroid/view/ViewGroup;

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p4, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 297
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 298
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->val$parent:Landroid/view/ViewGroup;

    instance-of v0, p1, Lde/telekom/epub/ui/views/PagingView;

    if-eqz v0, :cond_0

    .line 299
    check-cast p1, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 301
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;

    iget-object v1, v1, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->productDetailButton:Landroid/view/View;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->showContextMenu(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    :cond_1
    return-void
.end method
