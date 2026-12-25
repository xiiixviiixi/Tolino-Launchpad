.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;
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


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;)V
    .registers 2

    .line 880
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 883
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_43

    .line 884
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 885
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v1, "Starting online engine..."

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V

    .line 887
    :cond_3b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->start(Landroid/content/Context;)V

    .line 888
    return-void

    .line 883
    :cond_43
    :goto_43
    return-void
.end method
