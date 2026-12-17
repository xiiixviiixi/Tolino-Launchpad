.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BookmarkLongClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V
    .locals 0

    .line 226
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 7

    .line 230
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4

    .line 232
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 233
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/util/List;)Ljava/util/List;

    .line 235
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$800(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->smartUrlFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 236
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 238
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 239
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v0, v3

    :cond_2
    if-eqz v0, :cond_4

    .line 244
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deleteBookmarksBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 245
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 246
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    .line 247
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const v0, 0x7f0e0100

    .line 248
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 247
    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    goto :goto_0

    .line 251
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 252
    new-instance v2, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-direct {v2}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;-><init>()V

    .line 253
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 254
    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setCreationDate(J)V

    .line 255
    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setLastUsageDate(J)V

    .line 256
    invoke-virtual {v2, v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setTitle(Ljava/lang/String;)V

    .line 257
    invoke-virtual {v2, p1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setUrl(Ljava/lang/String;)V

    .line 258
    invoke-static {v2}, Lde/telekom/epub/business/DataFacade;->insertBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long p1, v3, v5

    if-eqz p1, :cond_4

    .line 260
    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setPrimaryKey(J)V

    .line 261
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 262
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    .line 263
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const v0, 0x7f0e00ff

    .line 264
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 263
    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    :cond_4
    :goto_0
    return v1
.end method
