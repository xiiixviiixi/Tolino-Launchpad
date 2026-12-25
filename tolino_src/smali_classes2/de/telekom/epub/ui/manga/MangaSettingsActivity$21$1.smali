.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$1;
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

    .line 867
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 870
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->stop(Landroid/content/Context;)V

    .line 871
    :cond_11
    return-void
.end method
