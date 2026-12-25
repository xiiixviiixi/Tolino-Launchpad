.class Lde/telekom/epub/ui/manga/MangaDetailActivity$21;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->ensureBridgeAlive()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 2

    .line 841
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 844
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 845
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->bridgeStartedByUs:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3402(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 846
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->start(Landroid/content/Context;)V

    .line 847
    return-void
.end method
