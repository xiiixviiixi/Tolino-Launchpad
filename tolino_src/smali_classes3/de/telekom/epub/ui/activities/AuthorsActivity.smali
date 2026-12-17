.class public Lde/telekom/epub/ui/activities/AuthorsActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "AuthorsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;,
        Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;,
        Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;,
        Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;,
        Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static numberOfListElements:I


# instance fields
.field private authorListAdapter:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

.field private currentPage:I

.field private loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 234
    const-class v0, Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/AuthorsActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    const/4 v0, 0x1

    .line 238
    iput v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentPage:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 54
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter;
    .locals 0

    .line 54
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->authorListAdapter:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/business/beans/BeanAuthor;)Ljava/lang/Character;
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->getLetterForAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)Ljava/lang/Character;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;
    .locals 0

    .line 54
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->updateOverflowMenuButton()V

    return-void
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 54
    sget-object v0, Lde/telekom/epub/ui/activities/AuthorsActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/activities/AuthorsActivity;I)I
    .locals 0

    .line 54
    iput p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentPage:I

    return p1
.end method

.method private getLetterForAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)Ljava/lang/Character;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 294
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getNameSortable()Ljava/lang/String;

    move-result-object v1

    .line 295
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_1

    .line 296
    sget-object v2, Lde/telekom/epub/ui/activities/AuthorsActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getName():"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; getNameSortable():"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    if-eqz v1, :cond_3

    .line 299
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "#"

    goto :goto_0

    .line 302
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const/4 v0, 0x0

    .line 304
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    return-object p1

    :cond_3
    return-object v0
.end method

.method private initCommonViews()V
    .locals 0

    .line 243
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->setLibHeaderTitle()V

    .line 244
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initTabs()V

    .line 246
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initMainMenu()V

    .line 247
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initContextMenu()V

    .line 248
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initPagingView()V

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f080106

    .line 286
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 287
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    new-instance v2, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;-><init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initMainMenu()V
    .locals 2

    .line 257
    new-instance v0, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 259
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initOverflowMenu()V

    return-void
.end method

.method private initOverflowMenu()V
    .locals 4

    const v0, 0x7f08010c

    .line 281
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 282
    new-instance v1, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    new-instance v2, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;-><init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initPagingView()V
    .locals 4

    const v0, 0x7f0800c2

    .line 312
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 313
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0801ce

    .line 315
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 316
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f0800e6

    .line 318
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 319
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefCurrentPageAuthors()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentPage:I

    .line 320
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setCurrentPage(I)V

    .line 321
    new-instance v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget v2, Lde/telekom/epub/ui/activities/AuthorsActivity;->numberOfListElements:I

    invoke-direct {v0, p0, v1, p0, v2}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->authorListAdapter:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    .line 322
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    sget v2, Lde/telekom/epub/ui/activities/AuthorsActivity;->numberOfListElements:I

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 323
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/AuthorsActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AuthorsActivity$1;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 346
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/AuthorsActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AuthorsActivity$2;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setSwipeGestureDetectionOuterLeftListener(Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;)V

    .line 357
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 358
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 359
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/AuthorsActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AuthorsActivity$3;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setPagingViewController(Lde/telekom/epub/ui/views/PagingView$PagingViewController;)V

    return-void
.end method

.method private initTabs()V
    .locals 5

    .line 382
    sget-object v0, Lde/telekom/epub/ui/activities/AuthorsActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initTabs"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0801cd

    .line 383
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0801ca

    .line 384
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f0801cb

    .line 385
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 387
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 388
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 390
    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 v3, 0x1

    .line 393
    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 394
    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->isSelectionMode:Z

    if-nez v3, :cond_1

    .line 395
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLibraryTab(I)V

    .line 398
    :cond_1
    new-instance v3, Lde/telekom/epub/ui/activities/AuthorsActivity$4;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity$4;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 415
    new-instance v3, Lde/telekom/epub/ui/activities/AuthorsActivity$5;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity$5;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 425
    new-instance v3, Lde/telekom/epub/ui/activities/AuthorsActivity$6;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity$6;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setLibHeaderTitle()V
    .locals 2

    const v0, 0x7f0800ac

    .line 252
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    # ChromePage removes the stock library header row; the view can be null.
    if-eqz v0, :done

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0356

    .line 253
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :done
    return-void
.end method

.method private startWifiSettingsForResult()V
    .locals 2

    .line 504
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.intent.ACTION_WIFI_SETTINGS_CLOSE_ON_CONNECTION"

    .line 505
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0xa

    .line 506
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private updateOverflowMenuButton()V
    .locals 5

    .line 263
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->isSelectionMode:Z

    if-nez v0, :cond_6

    iget v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentActionType:I

    if-nez v0, :cond_6

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz v0, :cond_6

    .line 264
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->authorListAdapter:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 268
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfDownloadableDeliverables()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 269
    :goto_0
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfUploadableDeliverables()I

    move-result v3

    if-lez v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-nez v0, :cond_4

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    .line 275
    :cond_4
    :goto_2
    iget-object v4, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->mainMenuButtonOverflow:Landroid/view/View;

    if-eqz v1, :cond_5

    goto :goto_3

    :cond_5
    const/16 v2, 0x8

    :goto_3
    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    .line 276
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v1, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-virtual {v1, v0, v3}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->setButtonVisibility(ZZ)V

    :cond_6
    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 1

    .line 542
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->authorListAdapter:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->deselectAllCheckboxes(Z)V

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080105

    return v0
.end method

.method protected getSelectedItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 552
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->authorListAdapter:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public onCheckChanged(Z)V
    .locals 0

    .line 562
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->checkSelectAllCheckBox(Z)V

    .line 563
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->setReadyButtonEnableState()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 449
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 450
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f09002b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/AuthorsActivity;->numberOfListElements:I

    const p1, 0x7f0b0036

    .line 451
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->setContentView(I)V

    .line 452
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->checkForClearedStackState(Landroid/content/Intent;)V

    .line 453
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->initCommonViews()V

    return-void
.end method

.method protected onDataChanged()V
    .locals 0

    .line 462
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->updateContentList()V

    .line 463
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 481
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 482
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    .line 483
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentPage:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefCurrentPageAuthors(I)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 472
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupLibraryLocalCloudToggle(Landroid/app/Activity;)V

    const-string v0, "TOLINO_MODE:auth resume"
    invoke-static {v0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->updateContentList()V

    .line 474
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 475
    sget-object v0, Lde/telekom/epub/ui/activities/AuthorsActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Loading library finished"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logEnd(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 0

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 0

    .line 492
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 493
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->updateContentList()V

    .line 494
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->resetPaging()V

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 0

    return-void
.end method

.method protected refreshContentList()V
    .locals 0

    .line 525
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->updateContentList()V

    return-void
.end method

.method protected selectAllItems()V
    .locals 1

    .line 547
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->authorListAdapter:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectAllItems()V

    return-void
.end method

.method public updateContentList()V
    .locals 3

    const-string v0, "TOLINO_MODE:auth upd"
    invoke-static {v0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 515
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->cancel(Z)Z

    .line 517
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;

    new-array v1, v1, [Ljava/lang/Void;

    .line 518
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity$LoadContentAsynchTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 519
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->setLibHeaderTitle()V

    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
