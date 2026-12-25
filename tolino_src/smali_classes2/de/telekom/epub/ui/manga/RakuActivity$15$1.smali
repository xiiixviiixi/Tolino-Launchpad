.class Lde/telekom/epub/ui/manga/RakuActivity$15$1;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity$15;)V
    .registers 2

    .line 453
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 456
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->stop(Landroid/content/Context;)V

    .line 457
    :cond_11
    return-void
.end method
