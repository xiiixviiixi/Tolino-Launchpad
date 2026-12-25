.class Lde/telekom/epub/ui/manga/RakuActivity$19;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->renderList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;

.field final synthetic val$pageGen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 742
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$19;->val$pageGen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/util/HashMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 745
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$900(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuActivity$19$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity$19$1;-><init>(Lde/telekom/epub/ui/manga/RakuActivity$19;Ljava/util/HashMap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 760
    return-void
.end method
