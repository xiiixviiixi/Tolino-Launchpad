.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

.field final synthetic val$fr:Lde/telekom/epub/ui/manga/RakuClient$Resp;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;Lde/telekom/epub/ui/manga/RakuClient$Resp;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1153
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->val$fr:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1156
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3002(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 1157
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 1158
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->val$fr:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1159
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadSources()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    goto :goto_39

    .line 1161
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->val$fr:Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Could not install source"

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$4000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1162
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadSources()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 1164
    :goto_39
    return-void
.end method
