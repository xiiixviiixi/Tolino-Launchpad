.class Lde/telekom/epub/ui/manga/MangaActivity$1;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 47
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$000(Lde/telekom/epub/ui/manga/MangaActivity;)Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_30

    .line 48
    :cond_25
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 49
    return-void

    .line 47
    :cond_30
    :goto_30
    return-void
.end method
