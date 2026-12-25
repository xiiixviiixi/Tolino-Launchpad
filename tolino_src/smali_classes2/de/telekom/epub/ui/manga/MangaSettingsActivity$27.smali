.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->doUninstall(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1195
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1198
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;->val$id:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuClient;->uninstallSource(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 1199
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27$1;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;Lde/telekom/epub/ui/manga/RakuClient$Resp;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1212
    return-void
.end method
