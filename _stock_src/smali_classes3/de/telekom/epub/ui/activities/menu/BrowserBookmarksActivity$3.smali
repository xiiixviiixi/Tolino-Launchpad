.class Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;
.super Ljava/lang/Object;
.source "BrowserBookmarksActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->showEditBookmarkDialog(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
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

    .line 303
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBookmarkBrowserCreationCanceled()V
    .locals 0

    return-void
.end method

.method public onBookmarkBrowserInserted(J)V
    .locals 0

    return-void
.end method

.method public onBookmarkBrowserUpdated(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 2

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$202(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Z)Z

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 310
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 311
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->notifyDataSetChanged()V

    .line 312
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$600(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    return-void
.end method
