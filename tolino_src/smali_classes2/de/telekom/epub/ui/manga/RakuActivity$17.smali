.class Lde/telekom/epub/ui/manga/RakuActivity$17;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->loadCurrent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;

.field final synthetic val$gen:I

.field final synthetic val$isSearch:Z

.field final synthetic val$query:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 628
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$query:Ljava/lang/String;

    iput p3, p0, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$gen:I

    iput-boolean p4, p0, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$isSearch:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 631
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$17;->val$query:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->search(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 632
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$900(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/RakuActivity$17$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity$17$1;-><init>(Lde/telekom/epub/ui/manga/RakuActivity$17;Lde/telekom/epub/ui/manga/RakuClient$Resp;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 672
    return-void
.end method
