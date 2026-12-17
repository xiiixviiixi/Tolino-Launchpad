.class public Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;
.super Ljava/lang/Object;
.source "ContextMenuHandlerLibraryForCollections.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;,
        Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private addTitlesButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private collection:Lde/telekom/epub/business/beans/BeanCollections;

.field private contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private contextMenuButtonListenerCollections:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

.field private deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private renameButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    const-class v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 62
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenuButtonListenerCollections:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->initContextMenuButtons()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenuButtonListenerCollections:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->addTitlesButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->renameButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method private initContextMenuButtons()V
    .locals 4

    .line 67
    new-instance v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$1;)V

    .line 68
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801bc

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 69
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801be

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 71
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801ba

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->addTitlesButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 73
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801bd

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->renameButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 75
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801bb

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 77
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ContextMenu;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "content_context_menu_hide_from_home_button"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getViewId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z
    .locals 8

    .line 127
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 128
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 129
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 130
    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 131
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1
.end method

.method private updateButtonVisibility(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 5

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v0, :cond_hide_label_done

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->isCollectionHidden(J)Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getToggleLabel(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(Ljava/lang/String;)V

    :cond_hide_label_done
    .line 100
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_0

    .line 101
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v3

    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->hasCollectionDownloadAbleContent(J)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 102
    iget-object v3, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v3, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    goto :goto_0

    .line 104
    :cond_0
    iget-object v3, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v3, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    :goto_0
    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v3

    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->hasCollectionUploadAbleContent(J)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    goto :goto_1

    .line 109
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 111
    :goto_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 115
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->renameButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    goto :goto_3

    .line 112
    :cond_3
    :goto_2
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->renameButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 118
    :goto_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 119
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->addTitlesButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    goto :goto_4

    .line 121
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->addTitlesButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 123
    :goto_4
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    return-void
.end method


# virtual methods
.method public hideMenu()Z
    .locals 2

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

.method public showContextMenuForCollection(Lde/telekom/epub/business/beans/BeanCollections;Landroid/view/View;)V
    .locals 7

    .line 87
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 90
    invoke-virtual {p2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 91
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 92
    sget-object v2, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "location[]={"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v1, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ";"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v1, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->updateButtonVisibility(Lde/telekom/epub/business/beans/BeanCollections;)V

    .line 95
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    aget v2, v1, v4

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v4

    div-int/2addr v4, v0

    add-int/2addr v2, v4

    aget v1, v1, v3

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    div-int/2addr p2, v0

    add-int/2addr v1, p2

    invoke-direct {p0, p1, v2, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z

    :cond_1
    return-void
.end method

.method public showMenu(II)V
    .locals 0

    return-void
.end method
