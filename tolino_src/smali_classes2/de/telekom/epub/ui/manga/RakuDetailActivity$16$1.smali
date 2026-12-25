.class Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$16;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$16;)V
    .registers 2

    .line 773
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 776
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncRunning:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3502(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 777
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncPending:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 778
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncPending:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3602(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 779
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$16;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncDownloadedToManga()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 781
    :cond_2a
    return-void
.end method
