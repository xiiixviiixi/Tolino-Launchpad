.class Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

.field final synthetic val$fchs:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$17;Lorg/json/JSONArray;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 597
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->val$fchs:Lorg/json/JSONArray;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 600
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_67

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_67

    .line 601
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2602(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 602
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v2, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2702(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 603
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->val$fchs:Lorg/json/JSONArray;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->buildOnlineChapters(Lorg/json/JSONArray;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2800(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lorg/json/JSONArray;)V

    .line 604
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v2, 0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoaded:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2902(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z

    .line 605
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1202(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)I

    .line 606
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v2, ""

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)V

    .line 607
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 608
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_66

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 609
    :cond_66
    return-void

    .line 600
    :cond_67
    :goto_67
    return-void
.end method
