.class Lde/telekom/epub/search/ControllerSearchResult$6;
.super Ljava/lang/Object;
.source "ControllerSearchResult.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/ControllerSearchResult;->updateSearchNavigation(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearchResult;

.field final synthetic val$enableSearchResultButtons:Z

.field final synthetic val$resultCount:I


# direct methods
.method constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;ZI)V
    .locals 0

    .line 302
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iput-boolean p2, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->val$enableSearchResultButtons:Z

    iput p3, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->val$resultCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 305
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$700(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->val$enableSearchResultButtons:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 306
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$800(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->val$enableSearchResultButtons:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 307
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$500(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/search/ControllerSearchResult$6;->val$resultCount:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
