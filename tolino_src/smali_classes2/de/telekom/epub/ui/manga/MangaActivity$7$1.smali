.class Lde/telekom/epub/ui/manga/MangaActivity$7$1;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

.field final synthetic val$list:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity$7;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 263
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->val$list:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$800(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v0

    if-nez v0, :cond_34

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_34

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$7;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$900(Lde/telekom/epub/ui/manga/MangaActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_34

    .line 267
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->val$list:Ljava/util/ArrayList;

    # setter for: Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1002(Lde/telekom/epub/ui/manga/MangaActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 268
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$7$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$7;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->applyFilter()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$500(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 269
    return-void

    .line 266
    :cond_34
    :goto_34
    return-void
.end method
