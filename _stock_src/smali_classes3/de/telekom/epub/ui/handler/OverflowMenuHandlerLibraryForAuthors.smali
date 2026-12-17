.class public Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;
.super Ljava/lang/Object;
.source "OverflowMenuHandlerLibraryForAuthors.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;,
        Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private hasDownloadAbleItems:Z

.field private hasUploadAbleItems:Z

.field private overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private overflowMenuButtonDownloadAll:Landroid/view/View;

.field private overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;

.field private overflowMenuButtonUploadAll:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->hasDownloadAbleItems:Z

    .line 40
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->hasUploadAbleItems:Z

    .line 43
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 44
    iput-object p2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->initOverflowMenuButtons()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)Landroid/view/View;
    .locals 0

    .line 14
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonDownloadAll:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;
    .locals 0

    .line 14
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)Landroid/view/View;
    .locals 0

    .line 14
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonUploadAll:Landroid/view/View;

    return-object p0
.end method

.method private initOverflowMenuButtons()V
    .locals 2

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f08010d

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonDownloadAll:Landroid/view/View;

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f08010e

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonUploadAll:Landroid/view/View;

    .line 57
    new-instance v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$1;)V

    .line 58
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonDownloadAll:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonUploadAll:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 65
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 66
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->updateButtonVisibility(Lde/telekom/epub/ui/views/ContextMenu;)V

    .line 67
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 68
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 69
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 70
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1

    :cond_0
    return v0
.end method

.method private updateButtonVisibility(Lde/telekom/epub/ui/views/ContextMenu;)V
    .locals 4

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonUploadAll:Landroid/view/View;

    iget-boolean v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->hasUploadAbleItems:Z

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenuButtonDownloadAll:Landroid/view/View;

    iget-boolean v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->hasDownloadAbleItems:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 78
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    return-void
.end method


# virtual methods
.method public hideMenu()Z
    .locals 2

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

.method public setButtonVisibility(ZZ)V
    .locals 0

    .line 49
    iput-boolean p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->hasDownloadAbleItems:Z

    .line 50
    iput-boolean p2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->hasUploadAbleItems:Z

    return-void
.end method

.method public showMenu(II)V
    .locals 1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z

    return-void
.end method
