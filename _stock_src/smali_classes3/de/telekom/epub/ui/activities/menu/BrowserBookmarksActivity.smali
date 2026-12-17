.class public Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "BrowserBookmarksActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;,
        Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$DeleteBookmarksAsyncTask;
    }
.end annotation


# static fields
.field private static numberOfListElements:I


# instance fields
.field private areItemsModified:Z

.field private bookmarkListAdapter:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

.field private bookmarks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation
.end field

.field private containerOptionModes:Landroid/widget/LinearLayout;

.field private currentBrowserTitle:Ljava/lang/String;

.field private currentBrowserUrl:Ljava/lang/String;

.field private headerTitle:Ljava/lang/String;

.field private menuButtonAdd:Landroid/view/View;

.field private menuButtonBack:Landroid/view/View;

.field private menuButtonDelete:Lde/telekom/epub/ui/views/TelekomButton;

.field private menuButtonGotoDeleteMode:Landroid/view/View;

.field private menuButtonGotoEditMode:Landroid/view/View;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;

.field private titleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    .line 231
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarks:Ljava/util/List;

    const/4 v0, 0x0

    .line 245
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->areItemsModified:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarkListAdapter:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/util/List;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->currentBrowserUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 34
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->currentBrowserUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 34
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarks:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->titleTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->containerOptionModes:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/views/TelekomButton;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonDelete:Lde/telekom/epub/ui/views/TelekomButton;

    return-object p0
.end method

.method static synthetic access$1500()I
    .locals 1

    .line 34
    sget v0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->numberOfListElements:I

    return v0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->showEditBookmarkDialog(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    return-void
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->returnSelectedBookmark(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->areItemsModified:Z

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->areItemsModified:Z

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->updateDeleteButton()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonGotoEditMode:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonGotoDeleteMode:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->switchBackToNormalMode()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonBack:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Landroid/view/View;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonAdd:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->currentBrowserTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 34
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->currentBrowserTitle:Ljava/lang/String;

    return-object p1
.end method

.method private initCommonViews()V
    .locals 0

    .line 359
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->initHeaderMenu()V

    .line 360
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->initPagingView()V

    return-void
.end method

.method private initHeaderMenu()V
    .locals 3

    const v0, 0x7f080154

    .line 249
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->titleTextView:Landroid/widget/TextView;

    const v0, 0x7f0e0105

    .line 250
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->headerTitle:Ljava/lang/String;

    .line 251
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 253
    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$MenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;)V

    const v1, 0x7f080153

    .line 254
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonBack:Landroid/view/View;

    const v2, 0x7f060108

    .line 255
    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 256
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonBack:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080152

    .line 258
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->containerOptionModes:Landroid/widget/LinearLayout;

    const v2, 0x7f080151

    .line 260
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonGotoEditMode:Landroid/view/View;

    .line 261
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->containerOptionModes:Landroid/widget/LinearLayout;

    const v2, 0x7f080150

    .line 264
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonGotoDeleteMode:Landroid/view/View;

    .line 265
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->containerOptionModes:Landroid/widget/LinearLayout;

    const v2, 0x7f08014e

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonAdd:Landroid/view/View;

    .line 268
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f08014f

    .line 270
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonDelete:Lde/telekom/epub/ui/views/TelekomButton;

    .line 271
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initPagingView()V
    .locals 4

    const v0, 0x7f0800e6

    .line 276
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const v1, 0x7f0e0104

    const v2, 0x7f0e0348

    const v3, 0x7f0e02f0

    .line 277
    invoke-static {p0, v1, v2, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createIconFontSpannableString(Landroid/content/Context;III)Landroid/text/SpannableString;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Landroid/text/Spannable;)V

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 296
    new-instance v0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarks:Ljava/util/List;

    invoke-direct {v0, p0, v1, p0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarkListAdapter:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    return-void
.end method

.method private returnSelectedBookmark(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 2

    .line 332
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setLastUsageDate(J)V

    .line 333
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 339
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 340
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 341
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.telekom.epub.application.EXTRA_BOOKMARK_BROWSER_ACTIVITY_URL"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 342
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->areItemsModified:Z

    const-string v1, "de.telekom.epub.intent.EXTRA_BOOKMARK_BROWSER_ACTIVITY_CHANGED_DATA"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 343
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->setResult(ILandroid/content/Intent;)V

    .line 344
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->finish()V

    return-void
.end method

.method private showEditBookmarkDialog(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 2

    .line 302
    new-instance v0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    invoke-direct {v0, p0, p1, v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;)V

    .line 327
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->show()V

    return-void
.end method

.method private switchBackToNormalMode()V
    .locals 2

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->titleTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->headerTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonDelete:Lde/telekom/epub/ui/views/TelekomButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->containerOptionModes:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarkListAdapter:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->resetDeletionOrEditMode()V

    return-void
.end method

.method private updateDeleteButton()V
    .locals 2

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->bookmarkListAdapter:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->getSelectedItemCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 351
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonDelete:Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    goto :goto_0

    .line 353
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->menuButtonDelete:Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08014d

    return v0
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 366
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->updateDeleteButton()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 181
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 182
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f09002b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->numberOfListElements:I

    const p1, 0x7f0b0043

    .line 183
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->setContentView(I)V

    .line 184
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->initCommonViews()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 189
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 190
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 198
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 199
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.telekom.epub.application.EXTRA_BOOKMARK_BROWSER_ACTIVITY_URL"

    .line 200
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->currentBrowserUrl:Ljava/lang/String;

    const-string v1, "com.telekom.epub.application.EXTRA_BOOKMARK_BROWSER_ACTIVITY_TITLE"

    .line 201
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->currentBrowserTitle:Ljava/lang/String;

    .line 202
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 204
    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 228
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
