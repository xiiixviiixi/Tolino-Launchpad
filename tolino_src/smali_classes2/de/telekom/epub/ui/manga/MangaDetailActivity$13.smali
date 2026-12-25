.class Lde/telekom/epub/ui/manga/MangaDetailActivity$13;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 2

    .line 289
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 292
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$802(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 293
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSortButton()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$900(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 294
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderVolumes()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 295
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortOnlineChapters()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 296
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1202(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)I

    .line 297
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # operator++ for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1308(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I

    .line 298
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderCurrent()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 299
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object p1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I

    move-result v2

    rem-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_3b

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x0

    :goto_3c
    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 300
    return-void
.end method
