.class Lde/telekom/epub/ui/views/PagingView$7;
.super Ljava/lang/Object;
.source "PagingView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PagingView;->initPagingGridView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PagingView;

.field final synthetic val$position:I

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PagingView;Landroid/view/View;I)V
    .locals 0

    .line 563
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$7;->this$0:Lde/telekom/epub/ui/views/PagingView;

    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView$7;->val$view:Landroid/view/View;

    iput p3, p0, Lde/telekom/epub/ui/views/PagingView$7;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 6

    .line 567
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lde/telekom/epub/ui/views/PagingView;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onLongClick("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView$7;->val$view:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$7;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$7;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$1700(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/AdapterView$OnItemLongClickListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 569
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$7;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 570
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$7;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$1700(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/AdapterView$OnItemLongClickListener;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lde/telekom/epub/ui/views/PagingView$7;->val$view:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/views/PagingView$7;->val$position:I

    int-to-long v4, v3

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemLongClickListener;->onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
