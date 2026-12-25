.class Lde/telekom/epub/ui/manga/MangaDetailActivity$18;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->postOnlineError(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$gen:I

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 616
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 619
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_37

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_37

    .line 620
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2602(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 621
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->val$message:Ljava/lang/String;

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2702(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 622
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 623
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 624
    :cond_36
    return-void

    .line 619
    :cond_37
    :goto_37
    return-void
.end method
