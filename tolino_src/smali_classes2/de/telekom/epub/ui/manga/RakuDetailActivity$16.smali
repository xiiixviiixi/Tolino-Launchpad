.class Lde/telekom/epub/ui/manga/RakuDetailActivity$16;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncDownloadedToManga()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$dir:Ljava/lang/String;

.field final synthetic val$list:Lorg/json/JSONArray;

.field final synthetic val$manga:Ljava/lang/String;

.field final synthetic val$source:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;ILorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 747
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$total:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$list:Lorg/json/JSONArray;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$dir:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$source:Ljava/lang/String;

    iput-object p6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$manga:Ljava/lang/String;

    iput-object p7, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 751
    const-string v0, "TOLINO_RAKU"

    .line 752
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    :try_start_4
    iget v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$total:I

    if-ge v1, v3, :cond_7a

    .line 753
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$list:Lorg/json/JSONArray;

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 754
    if-nez v3, :cond_11

    goto :goto_77

    .line 755
    :cond_11
    const-string v4, "id"

    const-string v5, ""

    invoke-static {v3, v4, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 756
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_20

    goto :goto_77

    .line 757
    :cond_20
    iget-object v5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$dir:Ljava/lang/String;

    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$source:Ljava/lang/String;

    iget-object v7, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$manga:Ljava/lang/String;

    invoke-static {v5, v6, v7, v4}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 758
    if-nez v4, :cond_2d

    goto :goto_77

    .line 759
    :cond_2d
    iget v5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$total:I

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;
    invoke-static {v3, v1, v5}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3300(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object v5

    .line 760
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {v6}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$title:Ljava/lang/String;

    .line 761
    invoke-static {v7, v5, v4}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 760
    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 762
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$title:Ljava/lang/String;

    invoke-static {v6, v4, v5}, Lde/telekom/epub/ui/manga/MangaStore;->importChapter(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 763
    if-eqz v4, :cond_77

    .line 764
    nop

    .line 765
    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3200(Lorg/json/JSONObject;)D

    move-result-wide v2

    invoke-static {v4, v2, v3}, Lde/telekom/epub/ui/manga/AniListSync;->rememberChapterNumber(Ljava/io/File;D)V

    .line 766
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saved chapter to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    .line 752
    :cond_77
    :goto_77
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 769
    :cond_7a
    if-eqz v2, :cond_83

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->val$title:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveLibraryAndCover(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3400(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    :try_end_83
    .catchall {:try_start_4 .. :try_end_83} :catchall_84

    .line 772
    :cond_83
    goto :goto_9b

    .line 770
    :catchall_84
    move-exception v1

    .line 771
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sync downloads failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    :goto_9b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$16$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$16;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 783
    return-void
.end method
