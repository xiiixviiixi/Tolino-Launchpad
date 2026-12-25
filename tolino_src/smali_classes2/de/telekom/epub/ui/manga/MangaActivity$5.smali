.class Lde/telekom/epub/ui/manga/MangaActivity$5;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 2

    .line 157
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 160
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->online:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$400(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    .line 162
    :cond_9
    :try_start_9
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    const-string v1, "de.telekom.epub.ui.manga.RakuActivity"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 165
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1a
    .catchall {:try_start_9 .. :try_end_1a} :catchall_1b

    .line 168
    goto :goto_34

    .line 166
    :catchall_1b
    move-exception p1

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "discover launch failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_MANGA"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    :goto_34
    return-void
.end method
