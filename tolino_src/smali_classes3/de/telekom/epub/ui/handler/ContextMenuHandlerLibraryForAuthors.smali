.class public Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;
.super Ljava/lang/Object;
.source "ContextMenuHandlerLibraryForAuthors.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;,
        Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private author:Lde/telekom/epub/business/beans/BeanAuthor;

.field private contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private contextMenuButtonListenerAuthors:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;

.field private downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 49
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenuButtonListenerAuthors:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->initContextMenuButtons()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/business/beans/BeanAuthor;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenuButtonListenerAuthors:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method private initContextMenuButtons()V
    .locals 4

    .line 54
    new-instance v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$1;)V

    .line 55
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801bc

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 56
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801be

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 58
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ContextMenu;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "content_context_menu_hide_from_home_button"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getViewId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z
    .locals 8

    .line 99
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 100
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 101
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 102
    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 103
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1
.end method

.method private updateButtonVisibility(Lde/telekom/epub/business/beans/BeanAuthor;)Z
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v0, :cond_hide_label_done

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->isAuthorHidden(Lde/telekom/epub/business/beans/BeanAuthor;)Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getToggleLabel(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(Ljava/lang/String;)V

    :cond_hide_label_done
    .line 88
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasUploadableDeliverables()Z

    move-result v0

    .line 91
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasDownloadableDeliverables()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 93
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->uploadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/16 v3, 0x8

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 94
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->downloadAllButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 95
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    move-result p1

    return p1
.end method


# virtual methods
.method public hideMenu()Z
    .locals 2

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

.method public showContextMenuForAuthor(Lde/telekom/epub/business/beans/BeanAuthor;Landroid/view/View;)Z
    .locals 7

    .line 69
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    new-array v3, v0, [I

    .line 73
    invoke-virtual {p2, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 74
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 75
    sget-object v4, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "location[]={"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v3, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ";"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v3, v1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->updateButtonVisibility(Lde/telekom/epub/business/beans/BeanAuthor;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 78
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    aget v2, v3, v2

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v4

    div-int/2addr v4, v0

    add-int/2addr v2, v4

    aget v3, v3, v1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    div-int/2addr p2, v0

    add-int/2addr v3, p2

    invoke-direct {p0, p1, v2, v3}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public showMenu(II)V
    .locals 0

    return-void
.end method
