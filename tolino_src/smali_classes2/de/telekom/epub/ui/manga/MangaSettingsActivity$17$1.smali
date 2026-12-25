.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->onResult(Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

.field final synthetic val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 595
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 598
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_c2

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_1a

    goto/16 :goto_c2

    .line 599
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$802(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 600
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->val$token:Ljava/lang/String;

    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    return-void

    .line 601
    :cond_31
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    iget-boolean v0, v0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->ok:Z

    const-string v1, "TOLINO_ANILIST"

    if-eqz v0, :cond_68

    .line 602
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->val$token:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->name:Ljava/lang/String;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/AniListStore;->saveToken(Ljava/lang/String;Ljava/lang/String;)Z

    .line 603
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v2, ""

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 604
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AniList account verified as "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b3

    .line 605
    :cond_68
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    iget-boolean v0, v0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->invalidToken:Z

    if-eqz v0, :cond_95

    .line 606
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->clearToken()Z

    .line 607
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->message:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Connect again to renew access."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 608
    const-string v0, "AniList saved token was rejected"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b3

    .line 610
    :cond_95
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Check Wi-Fi and tap CHECK AGAIN."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 612
    :goto_b3
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 613
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 614
    return-void

    .line 598
    :cond_c2
    :goto_c2
    return-void
.end method
