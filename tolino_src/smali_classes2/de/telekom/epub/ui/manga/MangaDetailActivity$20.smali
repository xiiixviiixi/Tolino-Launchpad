.class Lde/telekom/epub/ui/manga/MangaDetailActivity$20;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$oc:Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 828
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$20;->val$oc:Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 831
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$20;->val$oc:Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->downloadChapter(Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V

    .line 832
    return-void
.end method
