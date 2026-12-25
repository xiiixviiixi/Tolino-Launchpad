.class Lde/telekom/epub/ui/manga/RakuDetailActivity$22;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->markOpened(Lorg/json/JSONObject;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$chId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1120
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->val$chId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1123
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->val$chId:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/RakuClient;->updateLastRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1124
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;->val$chId:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/manga/RakuClient;->markChapterRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1125
    return-void
.end method
