.class Lde/telekom/epub/search/ControllerSearchResult$5;
.super Ljava/lang/Object;
.source "ControllerSearchResult.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/ControllerSearchResult;->makeSearchResultMenuVisible(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearchResult;

.field final synthetic val$foundResult:Z

.field final synthetic val$searchInProgress:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;ZZ)V
    .locals 0

    .line 264
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iput-boolean p2, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$searchInProgress:Z

    iput-boolean p3, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$foundResult:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 267
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$400(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 268
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$400(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 270
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$500(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v2, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$searchInProgress:Z

    const/4 v3, 0x4

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 271
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$600(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v2, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$searchInProgress:Z

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    const/4 v2, 0x4

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 273
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$200(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v2, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$searchInProgress:Z

    if-nez v2, :cond_3

    iget-boolean v2, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$foundResult:Z

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    const/4 v2, 0x4

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 274
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$300(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v2, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$searchInProgress:Z

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lde/telekom/epub/search/ControllerSearchResult$5;->val$foundResult:Z

    if-nez v2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v1, 0x4

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
