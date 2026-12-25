.class Lde/telekom/epub/ui/manga/RakuDetailActivity$23;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->ensureAniListMeta()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1152
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lorg/json/JSONObject;)V
    .registers 4

    .line 1155
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$23;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1166
    return-void
.end method
