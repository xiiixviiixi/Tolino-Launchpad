.class Lde/telekom/epub/ui/adapter/ContentListAdapter$2;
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

.field final synthetic val$isSelectionMode:Z

.field final synthetic val$parent:Landroid/view/ViewGroup;

.field final synthetic val$viewHolder:Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/ContentListAdapter;Landroid/view/ViewGroup;ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V
    .locals 0

    .line 326
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$parent:Landroid/view/ViewGroup;

    iput-boolean p3, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$isSelectionMode:Z

    iput-object p4, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p5, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$viewHolder:Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 330
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$parent:Landroid/view/ViewGroup;

    instance-of v0, p1, Lde/telekom/epub/ui/views/PagingView;

    if-eqz v0, :cond_0

    .line 331
    check-cast p1, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 333
    :cond_0
    iget-boolean p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$isSelectionMode:Z

    if-eqz p1, :cond_2

    .line 334
    invoke-static {}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$600()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "click convertview except checkbox area "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$100(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 336
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$viewHolder:Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    goto :goto_0

    .line 338
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$viewHolder:Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    goto :goto_0

    .line 342
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 343
    invoke-static {}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$600()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ContentListAdapter  getView()  onTouch()  openContent("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->access$500(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->openContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_3
    :goto_0
    return-void
.end method
