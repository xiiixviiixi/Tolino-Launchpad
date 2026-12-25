.class Lde/telekom/epub/ui/manga/RakuDetailActivity$14$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$14;)V
    .registers 2

    .line 506
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 509
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->start(Landroid/content/Context;)V

    .line 510
    :cond_11
    return-void
.end method
