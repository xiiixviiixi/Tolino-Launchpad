.class Lde/telekom/epub/ui/manga/RakuDetailActivity$10;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 2

    .line 224
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 227
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 228
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->updateSortButton()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 229
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortChapters()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 230
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$702(Lde/telekom/epub/ui/manga/RakuDetailActivity;I)I

    .line 231
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # operator++ for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$808(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    .line 232
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 233
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object p1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v2

    rem-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_36

    goto :goto_37

    :cond_36
    const/4 v1, 0x0

    :goto_37
    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 234
    return-void
.end method
