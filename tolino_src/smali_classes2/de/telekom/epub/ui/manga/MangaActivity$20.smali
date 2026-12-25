.class Lde/telekom/epub/ui/manga/MangaActivity$20;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->showSeriesMenu(Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;

.field final synthetic val$pw:Landroid/widget/PopupWindow;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/widget/PopupWindow;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 809
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$20;->val$pw:Landroid/widget/PopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .registers 3

    .line 812
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->seriesMenu:Landroid/widget/PopupWindow;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/PopupWindow;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$20;->val$pw:Landroid/widget/PopupWindow;

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaActivity;->seriesMenu:Landroid/widget/PopupWindow;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$2502(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/widget/PopupWindow;)Landroid/widget/PopupWindow;

    .line 813
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 814
    :cond_22
    return-void
.end method
