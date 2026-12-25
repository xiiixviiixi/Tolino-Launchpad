.class Lde/telekom/epub/ui/manga/RakuDetailActivity$11;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->refreshLocalLibraryFlag()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 2

    .line 244
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    .line 248
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v2

    .line 247
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaStore;->findLibraryDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 249
    :goto_1b
    if-nez v0, :cond_1e

    return-void

    .line 250
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$11;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 262
    return-void
.end method
