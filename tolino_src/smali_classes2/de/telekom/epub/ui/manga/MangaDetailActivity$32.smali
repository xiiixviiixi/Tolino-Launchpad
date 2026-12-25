.class Lde/telekom/epub/ui/manga/MangaDetailActivity$32;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->showHeaderMenu(Landroid/view/View;)V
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

    .line 1424
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$32;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 1427
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$32;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4900(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1428
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$32;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->refreshAniListMetadata()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$5100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1429
    return-void
.end method
