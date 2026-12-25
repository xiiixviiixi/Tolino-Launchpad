.class Lde/telekom/epub/ui/manga/MangaDetailActivity$37;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMenu(Landroid/view/View;)V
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

    .line 1535
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$37;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 1538
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$37;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissCoverMenu()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$5500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1539
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$37;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->downloadAniListCover()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$5600(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1540
    return-void
.end method
