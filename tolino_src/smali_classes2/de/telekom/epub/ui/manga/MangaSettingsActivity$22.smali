.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadSources()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 946
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 949
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->installedSources()Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 950
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->availableSources()Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v1

    .line 951
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->settingsLanguages()Lorg/json/JSONArray;

    move-result-object v2

    .line 952
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;

    invoke-direct {v4, p0, v2, v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22$1;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;Lorg/json/JSONArray;Lde/telekom/epub/ui/manga/RakuClient$Resp;Lde/telekom/epub/ui/manga/RakuClient$Resp;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 998
    return-void
.end method
