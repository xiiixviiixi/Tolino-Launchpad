.class Lde/telekom/epub/ui/manga/MangaDetailActivity$59;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->showVolumeMenu(Lde/telekom/epub/ui/manga/MangaStore$Volume;Landroid/view/View;)V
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

    .line 1966
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$59;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$59;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1969
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$59;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$59;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmDeleteVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6900(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    .line 1970
    return-void
.end method
