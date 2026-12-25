.class Lde/telekom/epub/ui/manga/RakuDetailActivity$20;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->copyAndOpen(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$ch:Lorg/json/JSONObject;

.field final synthetic val$chId:Ljava/lang/String;

.field final synthetic val$fChTitle:Ljava/lang/String;

.field final synthetic val$fMangaTitle:Ljava/lang/String;

.field final synthetic val$sourcePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1041
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$fMangaTitle:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$fChTitle:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$sourcePath:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$ch:Lorg/json/JSONObject;

    iput-object p6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$chId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1044
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$fMangaTitle:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$fChTitle:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$sourcePath:Ljava/lang/String;

    .line 1045
    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$sourcePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1044
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 1047
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$sourcePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$fMangaTitle:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$fChTitle:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaStore;->importChapter(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1048
    if-eqz v0, :cond_3b

    .line 1049
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$ch:Lorg/json/JSONObject;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3200(Lorg/json/JSONObject;)D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/AniListSync;->rememberChapterNumber(Ljava/io/File;D)V

    .line 1050
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$fMangaTitle:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveLibraryAndCover(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3400(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1052
    :cond_3b
    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_48

    .line 1053
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_4a

    :cond_48
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$sourcePath:Ljava/lang/String;

    .line 1054
    :goto_4a
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$20;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1068
    return-void
.end method
