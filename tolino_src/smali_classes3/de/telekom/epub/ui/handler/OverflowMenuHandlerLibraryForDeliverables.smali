.class public Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;
.super Ljava/lang/Object;
.source "OverflowMenuHandlerLibraryForDeliverables.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;,
        Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private author:Lde/telekom/epub/business/beans/BeanAuthor;

.field private collection:Lde/telekom/epub/business/beans/BeanCollections;

.field private isStartedFromFamily:Z

.field private overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private overflowMenuButtonAddToCollection:Landroid/view/View;

.field private overflowMenuButtonAddToCollectionFinishedReading:Landroid/view/View;

.field private overflowMenuButtonDelete:Landroid/view/View;

.field private overflowMenuButtonDownload:Landroid/view/View;

.field private overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

.field private overflowMenuButtonRemoveFromCollection:Landroid/view/View;

.field private overflowMenuButtonRemoveFromCollectionFinishedReading:Landroid/view/View;

.field private overflowMenuButtonShare:Landroid/view/View;

.field private overflowMenuButtonSync:Landroid/view/View;

.field private overflowMenuButtonUpload:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 65
    const-class v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;)V
    .locals 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    .line 77
    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    .line 86
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 87
    iput-object p2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    .line 88
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->initOverflowMenuButtons()V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;Lde/telekom/epub/business/beans/BeanAuthor;)V
    .locals 1

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    .line 77
    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    .line 111
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 112
    iput-object p2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    .line 113
    iput-object p3, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz p1, :cond_0

    .line 115
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->initOverflowMenuButtons()V

    :cond_0
    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    .line 77
    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    .line 98
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 99
    iput-object p2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    .line 100
    iput-object p3, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    .line 101
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->initOverflowMenuButtons()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDownload:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonListener:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonUpload:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonShare:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDelete:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollection:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollection:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollectionFinishedReading:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollectionFinishedReading:Landroid/view/View;

    return-object p0
.end method

.method private initOverflowMenuButtons()V
    .locals 4

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d2

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDelete:Landroid/view/View;

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d7

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonUpload:Landroid/view/View;

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d3

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDownload:Landroid/view/View;

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d6

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonShare:Landroid/view/View;

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollection:Landroid/view/View;

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/MenuSliderButton;

    const v1, 0x7f0e0155

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(I)V

    .line 132
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d4

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollection:Landroid/view/View;

    .line 133
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollectionFinishedReading:Landroid/view/View;

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v1, 0x7f0801d5

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollectionFinishedReading:Landroid/view/View;

    .line 136
    new-instance v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$1;)V

    .line 137
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDelete:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 138
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonUpload:Landroid/view/View;

    if-eqz v1, :cond_2

    .line 141
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonShare:Landroid/view/View;

    if-eqz v1, :cond_3

    .line 143
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDownload:Landroid/view/View;

    if-eqz v1, :cond_4

    .line 146
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    :cond_4
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollection:Landroid/view/View;

    if-eqz v1, :cond_5

    .line 148
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollection:Landroid/view/View;

    if-eqz v1, :cond_6

    .line 150
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    :cond_6
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollectionFinishedReading:Landroid/view/View;

    if-eqz v1, :cond_7

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    :cond_7
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollectionFinishedReading:Landroid/view/View;

    if-eqz v1, :cond_8

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_8
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ContextMenu;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ContextMenu;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "content_overflow_menu_sync_button"

    const-string v0, "id"

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonSync:Landroid/view/View;

    if-nez v0, :sync_done

    new-instance v1, Lde/telekom/epub/ui/activities/CustomLauncherHelper$OverflowSyncClickListener;

    iget-object v2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/ContextMenu;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$OverflowSyncClickListener;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :sync_done
    return-void
.end method

.method private showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 157
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 158
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 159
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 160
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->updateButtonVisibility()V

    .line 161
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 162
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1

    :cond_0
    return v0
.end method

.method private updateButtonVisibility()V
    .locals 10

    .line 182
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    .line 184
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    const/16 v2, 0x8

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_6

    .line 185
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v5

    if-eqz v0, :cond_0

    .line 187
    invoke-static {v5, v6}, Lde/telekom/epub/business/DataFacade;->hasCollectionDownloadAbleContent(J)Z

    move-result v0

    .line 190
    invoke-static {v5, v6}, Lde/telekom/epub/business/DataFacade;->hasCollectionUploadAbleContent(J)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    const/4 v1, 0x0

    .line 195
    :goto_0
    iget-object v7, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v7

    if-eqz v7, :cond_2

    const/4 v5, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    goto :goto_2

    .line 198
    :cond_2
    iget-object v7, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto :goto_1

    :cond_3
    const/4 v7, 0x1

    const/4 v8, 0x1

    .line 204
    :goto_1
    invoke-static {v5, v6}, Lde/telekom/epub/business/DataFacade;->hasUnFinishedReadingItemsInCollection(J)Z

    move-result v9

    .line 207
    invoke-static {v5, v6}, Lde/telekom/epub/business/DataFacade;->hasFinishedReadingItemsInCollection(J)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    .line 211
    :goto_2
    iget-object v6, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollection:Landroid/view/View;

    if-eqz v7, :cond_5

    const/4 v7, 0x0

    goto :goto_3

    :cond_5
    const/16 v7, 0x8

    :goto_3
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_8

    .line 212
    :cond_6
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz v1, :cond_9

    if-eqz v0, :cond_7

    .line 214
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasDownloadableDeliverables()Z

    move-result v0

    .line 215
    iget-object v1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasUploadableDeliverables()Z

    move-result v1

    goto :goto_4

    :cond_7
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 217
    :goto_4
    iget-object v5, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanAuthor;->isAggregatedAuthor()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 218
    iget-object v5, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;

    move-result-object v5

    .line 219
    invoke-static {v5, v4}, Lde/telekom/epub/business/DataFacade;->hasAuthorDeliverablesOfFinishedReadings(Ljava/util/List;Z)Z

    move-result v9

    .line 220
    invoke-static {v5, v3}, Lde/telekom/epub/business/DataFacade;->hasAuthorDeliverablesOfFinishedReadings(Ljava/util/List;Z)Z

    move-result v5

    goto :goto_7

    .line 222
    :cond_8
    iget-object v5, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v5

    invoke-static {v5, v6, v4}, Lde/telekom/epub/business/DataFacade;->hasAuthorDeliverablesOfFinishedOrUnfinishedReadings(JZ)Z

    move-result v9

    .line 223
    iget-object v5, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v5

    invoke-static {v5, v6, v3}, Lde/telekom/epub/business/DataFacade;->hasAuthorDeliverablesOfFinishedOrUnfinishedReadings(JZ)Z

    move-result v5

    goto :goto_7

    :cond_9
    if-eqz v0, :cond_b

    .line 227
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfDownloadableDeliverables()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_5

    :cond_a
    const/4 v0, 0x0

    .line 230
    :goto_5
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfUploadableDeliverables()I

    move-result v1

    if-lez v1, :cond_c

    const/4 v1, 0x1

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    :cond_c
    const/4 v1, 0x0

    .line 234
    :goto_6
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasUnFinishedReadingItems()Z

    move-result v9

    .line 237
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLibraryShowFinishedReadings()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasFinishedReadingItems()Z

    move-result v5

    if-eqz v5, :cond_d

    const/4 v5, 0x1

    goto :goto_7

    :cond_d
    const/4 v5, 0x0

    :goto_7
    const/4 v8, 0x1

    .line 241
    :goto_8
    iget-object v6, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDelete:Landroid/view/View;

    if-eqz v6, :cond_e

    invoke-static {v4}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v6

    if-eqz v6, :cond_e

    const/4 v3, 0x0

    .line 245
    :cond_e
    iget-boolean v6, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    if-eqz v6, :cond_f

    .line 248
    invoke-virtual {p0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->hideOverflowMenuButtonRemoveFromCollection()V

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_9

    .line 250
    :cond_f
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->isActive()Z

    move-result v6

    .line 253
    :goto_9
    iget-object v7, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollection:Landroid/view/View;

    if-eqz v8, :cond_10

    const/4 v8, 0x0

    goto :goto_a

    :cond_10
    const/16 v8, 0x8

    :goto_a
    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    .line 254
    iget-object v7, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDelete:Landroid/view/View;

    if-eqz v3, :cond_11

    const/4 v3, 0x0

    goto :goto_b

    :cond_11
    const/16 v3, 0x8

    :goto_b
    invoke-virtual {v7, v3}, Landroid/view/View;->setVisibility(I)V

    .line 255
    iget-object v3, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonDownload:Landroid/view/View;

    if-eqz v0, :cond_12

    const/4 v0, 0x0

    goto :goto_c

    :cond_12
    const/16 v0, 0x8

    :goto_c
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonUpload:Landroid/view/View;

    if-eqz v1, :cond_13

    const/4 v1, 0x0

    goto :goto_d

    :cond_13
    const/16 v1, 0x8

    :goto_d
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 257
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonShare:Landroid/view/View;

    if-eqz v6, :cond_14

    const/4 v1, 0x0

    goto :goto_e

    :cond_14
    const/16 v1, 0x8

    :goto_e
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonAddToCollectionFinishedReading:Landroid/view/View;

    if-eqz v9, :cond_15

    const/4 v1, 0x0

    goto :goto_f

    :cond_15
    const/16 v1, 0x8

    :goto_f
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 259
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollectionFinishedReading:Landroid/view/View;

    if-eqz v5, :cond_16

    const/4 v2, 0x0

    :cond_16
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonSync:Landroid/view/View;

    if-nez v2, :sync_vis_done

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v3

    if-eqz v3, :sync_vis_hide

    const/4 v3, 0x0

    goto :sync_vis_set

    :sync_vis_hide
    const/16 v3, 0x8

    :sync_vis_set
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :sync_vis_done
    .line 260
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    return-void
.end method


# virtual methods
.method public hideMenu()Z
    .locals 2

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hideOverflowMenuButtonRemoveFromCollection()V
    .locals 2

    .line 284
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenuButtonRemoveFromCollection:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public isContextMenuShownAndNotHit(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 275
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

.method public setIsFamilyCollection(Z)V
    .locals 0

    .line 120
    iput-boolean p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    return-void
.end method

.method public showMenu(II)V
    .locals 1

    .line 280
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->overflowMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z

    return-void
.end method
