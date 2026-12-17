.class Lde/telekom/epub/search/ControllerSearchResult$4$1;
.super Ljava/lang/Object;
.source "ControllerSearchResult.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/ControllerSearchResult$4;->visit(Landroid/util/Pair;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/search/ControllerSearchResult$4;

.field final synthetic val$activity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$currentPosition:I

.field final synthetic val$numberOfResults:I

.field final synthetic val$pageOfSearchResult:I


# direct methods
.method constructor <init>(Lde/telekom/epub/search/ControllerSearchResult$4;Lde/telekom/epub/ui/activities/BasicViewerActivity;III)V
    .locals 0

    .line 230
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->this$1:Lde/telekom/epub/search/ControllerSearchResult$4;

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$activity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput p3, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$currentPosition:I

    iput p4, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$numberOfResults:I

    iput p5, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$pageOfSearchResult:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 233
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->this$1:Lde/telekom/epub/search/ControllerSearchResult$4;

    iget-object v0, v0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iget-object v0, v0, Lde/telekom/epub/search/ControllerSearchResult;->searchResult:Lde/telekom/epub/search/SearchResult;

    invoke-virtual {v0}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 234
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->this$1:Lde/telekom/epub/search/ControllerSearchResult$4;

    iget-object v0, v0, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$300(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 235
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$activity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v1, 0x7f0e0622

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$currentPosition:I

    .line 236
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget v4, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$numberOfResults:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget v4, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->val$pageOfSearchResult:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 235
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 238
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult$4$1;->this$1:Lde/telekom/epub/search/ControllerSearchResult$4;

    iget-object v1, v1, Lde/telekom/epub/search/ControllerSearchResult$4;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v1}, Lde/telekom/epub/search/ControllerSearchResult;->access$200(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
