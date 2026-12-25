.class Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;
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

    .line 523
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->loading:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2002(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 527
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_21

    goto :goto_2b

    .line 528
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14$2;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const-string v1, "Cannot reach the online engine. Go back and open Online again."

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 529
    return-void

    .line 527
    :cond_2b
    :goto_2b
    return-void
.end method
