.class Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;
.super Ljava/lang/Object;
.source "BrowserBookmarksActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 283
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 284
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isDeletionOrEditMode()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 285
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isDeletionMode()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 286
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->toogleBookmarkSelection(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    .line 287
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    goto :goto_0

    .line 289
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p2, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1800(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    goto :goto_0

    .line 292
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p2, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1900(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    :goto_0
    return-void
.end method
