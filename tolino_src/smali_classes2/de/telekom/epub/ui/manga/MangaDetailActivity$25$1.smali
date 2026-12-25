.class Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->onDone(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$25;)V
    .registers 2

    .line 1137
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1140
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_55

    .line 1141
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$2000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v1

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    goto :goto_54

    .line 1142
    :cond_36
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1143
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1144
    :cond_53
    return-void

    .line 1141
    :cond_54
    :goto_54
    return-void

    .line 1140
    :cond_55
    :goto_55
    return-void
.end method
