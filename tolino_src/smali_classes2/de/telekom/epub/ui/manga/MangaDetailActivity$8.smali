.class Lde/telekom/epub/ui/manga/MangaDetailActivity$8;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 376
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 379
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    .line 380
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v1, :cond_11

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    goto :goto_12

    :cond_11
    const/4 v1, 0x1

    .line 379
    :goto_12
    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/MangaOpen;->openMangaVolume(Landroid/app/Activity;Ljava/io/File;I)V

    .line 381
    return-void
.end method
