.class Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$4;
.super Ljava/lang/Object;
.source "BrowserBookmarksActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->returnSelectedBookmark(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

.field final synthetic val$bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$4;->val$bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 337
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$4;->val$bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->updateBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    return-void
.end method
