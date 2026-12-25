.class Lde/telekom/epub/ui/manga/RakuActivity$1;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/RakuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$1;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$1;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$1;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$1;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$100(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$1;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$100(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_30

    .line 61
    :cond_25
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$1;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$100(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 62
    return-void

    .line 60
    :cond_30
    :goto_30
    return-void
.end method
