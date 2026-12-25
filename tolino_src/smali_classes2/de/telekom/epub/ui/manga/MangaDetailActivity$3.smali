.class Lde/telekom/epub/ui/manga/MangaDetailActivity$3;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

.field final synthetic val$coverBox:Landroid/view/View;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 176
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;->val$coverBox:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 180
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;->val$coverBox:Landroid/view/View;

    if-eqz v2, :cond_11

    move-object p1, v2

    :cond_11
    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMenu(Landroid/view/View;)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$200(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/view/View;)V

    .line 181
    return v1
.end method
