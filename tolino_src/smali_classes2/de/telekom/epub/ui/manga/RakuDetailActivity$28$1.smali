.class Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

.field final synthetic val$chId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$28;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1347
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;->val$chId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1350
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$1;->val$chId:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->clearChapterProgress(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5500(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1351
    :cond_13
    return-void
.end method
