.class Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

.field final synthetic val$result:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$42;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1599
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->val$result:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1602
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6002(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 1603
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_60

    .line 1604
    :cond_1d
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->val$result:I

    const-string v2, "AniList cover"

    if-nez v0, :cond_49

    .line 1605
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1606
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1607
    :cond_3f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "AniList cover art downloaded."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5f

    .line 1609
    :cond_49
    const/4 v1, 0x1

    if-ne v0, v1, :cond_56

    .line 1610
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "No AniList match or cover was found for this title."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5f

    .line 1613
    :cond_56
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "Could not download the AniList cover.\n\nCheck Wi-Fi and try again."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1617
    :goto_5f
    return-void

    .line 1603
    :cond_60
    :goto_60
    return-void
.end method
