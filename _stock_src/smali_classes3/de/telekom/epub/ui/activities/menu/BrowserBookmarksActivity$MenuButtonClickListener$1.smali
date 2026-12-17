.class Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;
.super Ljava/lang/Object;
.source "BrowserBookmarksActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

.field final synthetic val$newBookmarkBrowser:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->val$newBookmarkBrowser:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBookmarkBrowserCreationCanceled()V
    .locals 2

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1002(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$902(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onBookmarkBrowserInserted(J)V
    .locals 4

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$202(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Z)Z

    const-wide/16 v2, -0x1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_1

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->val$newBookmarkBrowser:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setPrimaryKey(J)V

    .line 107
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->val$newBookmarkBrowser:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    const/4 v0, 0x0

    invoke-interface {p1, v0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 108
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v1, :cond_0

    .line 109
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$400(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 110
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$500(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 112
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->updateContentList(Ljava/util/List;)V

    .line 114
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$902(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1002(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onBookmarkBrowserUpdated(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 0

    return-void
.end method
