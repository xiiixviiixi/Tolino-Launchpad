.class Lde/telekom/epub/ui/views/PagingView$8;
.super Ljava/lang/Object;
.source "PagingView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PagingView;->initPagingListView()V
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

    .line 630
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$8;->this$0:Lde/telekom/epub/ui/views/PagingView;

    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView$8;->val$view:Landroid/view/View;

    iput p3, p0, Lde/telekom/epub/ui/views/PagingView$8;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 634
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lde/telekom/epub/ui/views/PagingView;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onClick("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView$8;->val$view:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$8;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$8;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$1600(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 636
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$8;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 637
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_1

    invoke-static {}, Lde/telekom/epub/ui/views/PagingView;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onItemClickListener="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView$8;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/PagingView;->access$1600(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$8;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$1600(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lde/telekom/epub/ui/views/PagingView$8;->val$view:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/views/PagingView$8;->val$position:I

    int-to-long v4, v3

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_2
    return-void
.end method
