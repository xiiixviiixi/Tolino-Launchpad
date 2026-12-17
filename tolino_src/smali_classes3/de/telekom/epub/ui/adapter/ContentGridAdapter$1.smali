.class Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;
.super Ljava/lang/Object;
.source "ContentGridAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initCoverImage(ILandroid/view/View;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

.field final synthetic val$convertView:Landroid/view/View;

.field final synthetic val$parent:Landroid/view/ViewGroup;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/ContentGridAdapter;Landroid/view/ViewGroup;Landroid/view/View;I)V
    .locals 0

    .line 313
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->val$parent:Landroid/view/ViewGroup;

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->val$convertView:Landroid/view/View;

    iput p4, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 6

    .line 317
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLongClick("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->val$parent:Landroid/view/ViewGroup;

    check-cast p1, Lde/telekom/epub/ui/views/PagingView;

    .line 319
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->getOnItemLongClickListener()Landroid/widget/AdapterView$OnItemLongClickListener;

    move-result-object v0

    .line 320
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->val$parent:Landroid/view/ViewGroup;

    instance-of v1, p1, Lde/telekom/epub/ui/views/PagingView;

    if-eqz v1, :cond_1

    .line 321
    check-cast p1, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    :cond_1
    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 324
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->val$convertView:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;->val$position:I

    const-wide/16 v4, 0x0

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemLongClickListener;->onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    :cond_2
    const/4 p1, 0x1

    return p1
.end method
