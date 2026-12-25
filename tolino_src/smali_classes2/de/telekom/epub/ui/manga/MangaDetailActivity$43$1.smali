.class Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->onDone(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

.field final synthetic val$changed:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$43;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1632
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->val$changed:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1635
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->metadataBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6202(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 1636
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_53

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_53

    .line 1637
    :cond_1d
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->val$changed:Z

    const-string v2, "AniList metadata"

    if-eqz v0, :cond_49

    .line 1638
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1639
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1640
    :cond_3f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "AniList metadata refreshed."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_52

    .line 1643
    :cond_49
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v1, "No AniList match was found, or the network is not available.\n\nCheck Wi-Fi and try again."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1647
    :goto_52
    return-void

    .line 1636
    :cond_53
    :goto_53
    return-void
.end method
