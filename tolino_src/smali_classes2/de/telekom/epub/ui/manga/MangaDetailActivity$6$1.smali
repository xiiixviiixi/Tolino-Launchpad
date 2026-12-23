.class Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

.field final synthetic val$loaded:Lde/telekom/epub/ui/manga/MangaStore$Series;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$6;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->val$loaded:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 233
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_34

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_34

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_34

    .line 234
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->val$loaded:Lde/telekom/epub/ui/manga/MangaStore$Series;

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$602(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindSeries()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 236
    return-void

    .line 233
    :cond_34
    :goto_34
    return-void
.end method
