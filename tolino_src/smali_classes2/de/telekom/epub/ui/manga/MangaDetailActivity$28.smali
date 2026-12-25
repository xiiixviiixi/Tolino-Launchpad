.class Lde/telekom/epub/ui/manga/MangaDetailActivity$28;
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

    .line 1286
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1289
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 1290
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->toggleSelected(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4600(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    .line 1291
    return-void

    .line 1293
    :cond_10
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    .line 1294
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v1, :cond_21

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    goto :goto_22

    :cond_21
    const/4 v1, 0x1

    .line 1293
    :goto_22
    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/MangaOpen;->openMangaVolume(Landroid/app/Activity;Ljava/io/File;I)V

    .line 1295
    return-void
.end method
