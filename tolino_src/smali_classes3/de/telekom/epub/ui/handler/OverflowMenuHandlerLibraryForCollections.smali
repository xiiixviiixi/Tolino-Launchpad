.class public Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;
.super Ljava/lang/Object;
.source "OverflowMenuHandlerLibraryForCollections.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;,
        Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private numberOfCollections:I

.field private onlyNotDeletableCollectionsExists:Z

.field private overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private overflowMenuButtonDeleteCollections:Landroid/view/View;

.field private overflowMenuButtonDownloadAll:Landroid/view/View;

.field private overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;

.field private overflowMenuButtonUploadAll:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->numberOfCollections:I

    .line 49
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->onlyNotDeletableCollectionsExists:Z

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 53
    iput-object p2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->initOverflowMenuButtons()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Landroid/view/View;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDeleteCollections:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Landroid/view/View;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDownloadAll:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Landroid/view/View;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonUploadAll:Landroid/view/View;

    return-object p0
.end method

.method private initOverflowMenuButtons()V
    .locals 2

    .line 58
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f080197

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDownloadAll:Landroid/view/View;

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f080198

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonUploadAll:Landroid/view/View;

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f080196

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDeleteCollections:Landroid/view/View;

    .line 62
    new-instance v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$1;)V

    .line 63
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDownloadAll:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonUploadAll:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDeleteCollections:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 71
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 72
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->updateButtonVisibility(Lde/telekom/epub/ui/views/ContextMenu;)V

    .line 73
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 74
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 75
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 76
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1

    :cond_0
    return v0
.end method

.method private updateButtonVisibility(Lde/telekom/epub/ui/views/ContextMenu;)V
    .locals 6

    .line 118
    iget v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->numberOfCollections:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_1

    .line 119
    iget-boolean v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->onlyNotDeletableCollectionsExists:Z

    xor-int/2addr v0, v1

    .line 122
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 124
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasAnyCollectionDownloadableContent()Z

    move-result v3

    .line 127
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasAnyCollectionUploadableContent()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 132
    :goto_0
    iget-object v4, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDownloadAll:Landroid/view/View;

    const/16 v5, 0x8

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 133
    iget-object v3, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonUploadAll:Landroid/view/View;

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 134
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenuButtonDeleteCollections:Landroid/view/View;

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    const/16 v2, 0x8

    :goto_3
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 135
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    return-void
.end method


# virtual methods
.method public hideMenu()Z
    .locals 2

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 142
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isContextMenuShownAndNotHit(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/ContextMenu;->hitTest(Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public shouldOverflowMenuVisible(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)Z"
        }
    .end annotation

    .line 89
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->numberOfCollections:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    if-ne v0, v2, :cond_3

    sub-int/2addr v0, v2

    .line 93
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanCollections;

    .line 94
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->onlyNotDeletableCollectionsExists:Z

    if-eqz p1, :cond_5

    .line 96
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 97
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasAnyCollectionDownloadableContent()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasAnyCollectionUploadableContent()Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_2

    .line 102
    :cond_3
    iput-boolean v2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->onlyNotDeletableCollectionsExists:Z

    .line 103
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanCollections;

    .line 104
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v0

    if-nez v0, :cond_4

    .line 105
    iput-boolean v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->onlyNotDeletableCollectionsExists:Z

    :cond_5
    const/4 v1, 0x1

    :cond_6
    :goto_2
    return v1
.end method

.method public showMenu(II)V
    .locals 1

    .line 155
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z

    return-void
.end method
