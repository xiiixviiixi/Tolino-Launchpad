.class Lde/telekom/epub/ui/manga/RakuActivity$15$2;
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

    .line 466
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$2;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 469
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$2;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$2;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$2;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_31

    .line 470
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$2;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->hideSetup()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1100(Lde/telekom/epub/ui/manga/RakuActivity;)V

    .line 471
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$2;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const-string v1, "Starting online engine..."

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1200(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    .line 472
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$15$2;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$15;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->start(Landroid/content/Context;)V

    .line 473
    return-void

    .line 469
    :cond_31
    :goto_31
    return-void
.end method
