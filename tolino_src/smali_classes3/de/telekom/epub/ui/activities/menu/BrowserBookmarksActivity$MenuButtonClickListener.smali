.class Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;
.super Ljava/lang/Object;
.source "BrowserBookmarksActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isDeletionOrEditMode()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 86
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$600(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    goto/16 :goto_0

    .line 88
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$200(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Z

    move-result v0

    const-string v2, "de.telekom.epub.intent.EXTRA_BOOKMARK_BROWSER_ACTIVITY_CHANGED_DATA"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->setResult(ILandroid/content/Intent;)V

    .line 91
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->finish()V

    goto/16 :goto_0

    .line 93
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$800(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 94
    new-instance p1, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-direct {p1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;-><init>()V

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setUrl(Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setTitle(Ljava/lang/String;)V

    .line 99
    :cond_2
    new-instance v0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    invoke-direct {v0, v1, p1, v2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;)V

    .line 132
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->show()V

    goto/16 :goto_0

    .line 133
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$500(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    if-ne p1, v0, :cond_4

    .line 134
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const v3, 0x7f0e0106

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object p1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 137
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->enableDeleteMode()V

    goto :goto_0

    .line 138
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$400(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 139
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const v1, 0x7f0e0107

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 141
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->enableEditMode()V

    goto :goto_0

    .line 142
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    if-ne p1, v0, :cond_6

    .line 143
    new-instance p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    const/4 v2, 0x0

    invoke-direct {p1, v0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;)V

    new-array v0, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_6
    :goto_0
    return-void
.end method
