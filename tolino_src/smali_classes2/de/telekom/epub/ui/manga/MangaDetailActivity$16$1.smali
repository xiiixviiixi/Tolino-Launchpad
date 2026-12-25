.class Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

.field final synthetic val$loaded:Lde/telekom/epub/ui/manga/MangaStore$Series;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$16;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 456
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->val$loaded:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 459
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_4a

    .line 460
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->val$loaded:Lde/telekom/epub/ui/manga/MangaStore$Series;

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2002(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 461
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindSeries()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 462
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 463
    :cond_49
    return-void

    .line 459
    :cond_4a
    :goto_4a
    return-void
.end method
