.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

.field final synthetic val$fok:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 901
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->val$fok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 904
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeConnecting:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2802(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 905
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_64

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$gen:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v2

    if-eq v0, v2, :cond_21

    goto :goto_64

    .line 906
    :cond_21
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->val$fok:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_49

    .line 907
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 908
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v0

    if-ne v0, v2, :cond_63

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 909
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadSources()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    goto :goto_63

    .line 912
    :cond_49
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 913
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v0

    if-ne v0, v2, :cond_63

    .line 914
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v1, "Could not start the online engine.\n\nMake sure the helper is installed, then open Sources again to try again."

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V

    .line 918
    :cond_63
    :goto_63
    return-void

    .line 905
    :cond_64
    :goto_64
    return-void
.end method
