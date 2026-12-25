.class Lde/telekom/epub/ui/manga/MangaActivity$12$1;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

.field final synthetic val$list:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity$12;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 402
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->val$list:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 405
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$000(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v0

    if-nez v0, :cond_6e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$12;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_6e

    .line 406
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1300(Lde/telekom/epub/ui/manga/MangaActivity;)Ljava/util/ArrayList;

    move-result-object v0

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->listSig(Ljava/util/ArrayList;)Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1200(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->val$list:Ljava/util/ArrayList;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->listSig(Ljava/util/ArrayList;)Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1200(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 407
    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->val$list:Ljava/util/ArrayList;

    # setter for: Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;
    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1302(Lde/telekom/epub/ui/manga/MangaActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 408
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->bindResume()V
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1400(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 409
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->applyFilter()Z
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$800(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v1

    .line 410
    if-nez v0, :cond_57

    if-eqz v1, :cond_6d

    :cond_57
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6d

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$12$1;->this$1:Lde/telekom/epub/ui/manga/MangaActivity$12;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 413
    :cond_6d
    return-void

    .line 405
    :cond_6e
    :goto_6e
    return-void
.end method
