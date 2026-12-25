.class Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

.field final synthetic val$ok:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$44;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1664
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->val$ok:Z

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1667
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6002(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 1668
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_68

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_68

    .line 1669
    :cond_1d
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->val$ok:Z

    const-string v2, "Main source cover"

    if-eqz v0, :cond_49

    .line 1670
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1671
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1672
    :cond_3f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "Main source cover art downloaded."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67

    .line 1674
    :cond_49
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->val$url:Ljava/lang/String;

    if-eqz v0, :cond_5e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_54

    goto :goto_5e

    .line 1679
    :cond_54
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "Could not download the main source cover.\n\nCheck Wi-Fi and try again."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67

    .line 1675
    :cond_5e
    :goto_5e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "No cover link is saved for this manga.\n\nOpen it in Discover once, then try again."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1683
    :goto_67
    return-void

    .line 1668
    :cond_68
    :goto_68
    return-void
.end method
