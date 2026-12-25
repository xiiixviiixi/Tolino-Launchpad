.class Lde/telekom/epub/ui/manga/MangaDetailActivity$29;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1297
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 1300
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_11

    .line 1301
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->toggleSelected(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4600(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    .line 1302
    return v1

    .line 1304
    :cond_11
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showVolumeMenu(Lde/telekom/epub/ui/manga/MangaStore$Volume;Landroid/view/View;)V
    invoke-static {v0, v2, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4700(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;Landroid/view/View;)V

    .line 1305
    return v1
.end method
