.class Lde/telekom/epub/ui/manga/MangaDetailActivity$54;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmDeleteSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$targets:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1869
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$54;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$54;->val$targets:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1872
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$54;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$54;->val$targets:Ljava/util/ArrayList;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedVolumes(Ljava/util/ArrayList;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/util/ArrayList;)V

    .line 1873
    return-void
.end method
