.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;)V
    .registers 2

    .line 271
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 275
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # operator++ for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$708(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$802(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v1, ""

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 278
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 280
    return-void
.end method
