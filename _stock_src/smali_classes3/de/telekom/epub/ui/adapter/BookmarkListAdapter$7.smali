.class Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;
.super Ljava/lang/Object;
.source "BookmarkListAdapter.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

.field final synthetic val$bookmark:Lde/telekom/epub/business/beans/BeanBookmark;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Lde/telekom/epub/business/beans/BeanBookmark;)V
    .locals 0

    .line 463
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;->val$bookmark:Lde/telekom/epub/business/beans/BeanBookmark;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 467
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;->val$bookmark:Lde/telekom/epub/business/beans/BeanBookmark;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 468
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$500(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 469
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$500(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 470
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 471
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$600(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;->val$bookmark:Lde/telekom/epub/business/beans/BeanBookmark;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanBookmark;->getDocumentPosition()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;->onItemClick(Ljava/lang/String;)V

    .line 472
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    :cond_0
    return v1
.end method
