.class public Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;
.super Ljava/lang/Object;
.source "ContextMenuHandlerLibraryForDeliverables.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;,
        Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private addToCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private addToCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field private contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private detailsButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private downloadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private isStartedFromFamily:Z

.field private libraryContextMenuButtonListener:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

.field private loanRenewButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private loanReturnButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private readiumButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private removeFromCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private removeFromCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private shareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private unShareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private updateLayout:Z

.field private uploadButton:Lde/telekom/epub/ui/views/MenuSliderButton;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 213
    const-class v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;)V
    .locals 1

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 231
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->updateLayout:Z

    .line 232
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    .line 235
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

    .line 236
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 237
    iput-object p3, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->libraryContextMenuButtonListener:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    .line 238
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->initContextMenuButtons()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->readiumButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->libraryContextMenuButtonListener:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanReturnButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanRenewButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->detailsButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->uploadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->downloadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->shareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->unShareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method private hideNonFamilyMenuItems()V
    .locals 2

    .line 316
    iget-boolean v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    if-eqz v0, :cond_0

    .line 317
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanReturnButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanRenewButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->uploadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 320
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->readiumButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private initContextMenuButtons()V
    .locals 4

    .line 246
    new-instance v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$1;)V

    .line 248
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801bf

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_0

    .line 250
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c3

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanReturnButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_1

    .line 255
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanRenewButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_2

    .line 260
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c9

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->uploadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_3

    .line 265
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c7

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->shareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 269
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c8

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->unShareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 270
    iget-object v2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->shareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v2, :cond_4

    if-eqz v1, :cond_4

    .line 271
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->unShareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    :cond_4
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c0

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->detailsButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_5

    .line 277
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 280
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->downloadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_6

    .line 282
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    :cond_6
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801b5

    .line 286
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_7

    .line 288
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 290
    :cond_7
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c5

    .line 291
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_8

    .line 293
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    :cond_8
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801b6

    .line 296
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_9

    .line 298
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    :cond_9
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c6

    .line 301
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_a

    .line 303
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 306
    :cond_a
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801c4

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->readiumButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_b

    .line 308
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 312
    :cond_b
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ContextMenu;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "content_context_menu_hide_from_home_button"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getViewId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_c

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->hideNonFamilyMenuItems()V

    return-void
.end method

.method private initVisibilityOfCollectionFinisedReading(Z)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_0

    .line 455
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 456
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    goto :goto_0

    .line 458
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 459
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z
    .locals 8

    .line 402
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 403
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 404
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 405
    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    .line 406
    iget-boolean v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->updateLayout:Z

    if-eqz v0, :cond_0

    .line 407
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    .line 408
    iput-boolean v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->updateLayout:Z

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 411
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public hideContextMenuButtonAddToCollection()V
    .locals 2

    .line 430
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    return-void
.end method

.method public hideContextMenuButtonAddToCollectionFinishedReading()V
    .locals 2

    .line 444
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->addToCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    return-void
.end method

.method public hideContextMenuButtonRemoveFromCollectionFinishedReading()V
    .locals 2

    .line 449
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionFinishedReadingButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    return-void
.end method

.method public hideMenu()Z
    .locals 2

    .line 416
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 417
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

    .line 52
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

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

    .line 242
    iput-boolean p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->isStartedFromFamily:Z

    return-void
.end method

.method public showContextMenuButtonRemoveFromCollection()V
    .locals 2

    .line 439
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->removeFromCollectionButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    return-void
.end method

.method public showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V
    .locals 11

    .line 327
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->setDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 328
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->hideFromHomeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v0, :cond_hide_label_done

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->isBookHidden(J)Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getToggleLabel(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(Ljava/lang/String;)V

    :cond_hide_label_done
    .line 329
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->initVisibilityOfCollectionFinisedReading(Z)V

    .line 330
    invoke-static {p1}, Lde/telekom/epub/application/SDCardHelper;->getFileLocationIndicator(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    move-result-object v0

    .line 331
    sget-boolean v1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v1, :cond_0

    .line 332
    sget-object v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fileLocationIndicator="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->uploadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    const-wide/16 v3, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-eq v0, v2, :cond_2

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v0, v2, :cond_2

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v0, v2, :cond_2

    .line 337
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 338
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    sget-object v7, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-eq v2, v7, :cond_2

    .line 339
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    sget-object v7, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-eq v2, v7, :cond_2

    .line 340
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v2

    if-nez v2, :cond_2

    .line 341
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v2

    if-nez v2, :cond_2

    .line 342
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v7

    cmp-long v2, v7, v3

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/16 v2, 0x8

    .line 334
    :goto_1
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 345
    invoke-static {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->isSampleUploadable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 346
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->uploadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v1, v6}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 347
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->uploadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const v2, 0x7f0e015d

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(I)V

    .line 350
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->downloadButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v0, v2, :cond_5

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v0, v2, :cond_5

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v0, v2, :cond_5

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne v0, v2, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    const/16 v2, 0x8

    :goto_3
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 355
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->isActive()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 356
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->shareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->isShareable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x0

    goto :goto_4

    :cond_6
    const/16 v2, 0x8

    :goto_4
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 357
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->unShareButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->isUnShareable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v2

    if-eqz v2, :cond_7

    const/4 v2, 0x0

    goto :goto_5

    :cond_7
    const/16 v2, 0x8

    :goto_5
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 359
    :cond_8
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->readiumButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v2

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v2, v8, :cond_b

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    sget-object v9, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v2, v9, :cond_b

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v0, v2, :cond_b

    .line 361
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsAppproperties()I

    move-result v0

    if-eq v0, v7, :cond_9

    goto :goto_6

    :cond_9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xf

    if-ge v0, v2, :cond_a

    goto :goto_6

    :cond_a
    const/4 v0, 0x0

    goto :goto_7

    :cond_b
    :goto_6
    const/16 v0, 0x8

    .line 359
    :goto_7
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 366
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_8

    :cond_c
    const/4 v0, 0x0

    :goto_8
    if-nez v0, :cond_e

    .line 367
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v0

    const-wide/16 v9, -0x1

    cmp-long v2, v0, v9

    if-eqz v2, :cond_d

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v0

    cmp-long v2, v0, v3

    if-eqz v2, :cond_d

    goto :goto_9

    :cond_d
    const/4 v0, 0x0

    goto :goto_a

    :cond_e
    :goto_9
    const/4 v0, 0x1

    .line 369
    :goto_a
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanReturnButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v0, :cond_f

    const/4 v2, 0x0

    goto :goto_b

    :cond_f
    const/16 v2, 0x8

    :goto_b
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 370
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanRenewButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v0, :cond_10

    const/4 v2, 0x0

    goto :goto_c

    :cond_10
    const/16 v2, 0x8

    :goto_c
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 372
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v1

    if-nez v1, :cond_16

    .line 374
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 375
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanReturnButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v0, :cond_11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v9

    cmp-long v4, v2, v9

    if-gez v4, :cond_11

    const/4 v2, 0x0

    goto :goto_d

    :cond_11
    const/16 v2, 0x8

    :goto_d
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    :cond_12
    if-eqz v0, :cond_13

    .line 378
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v1

    if-ne v0, v1, :cond_13

    const/4 v0, 0x1

    goto :goto_e

    :cond_13
    const/4 v0, 0x0

    :goto_e
    if-eqz v0, :cond_14

    .line 379
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-gez p1, :cond_14

    const/4 p1, 0x1

    goto :goto_f

    :cond_14
    const/4 p1, 0x0

    .line 380
    :goto_f
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->loanRenewButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz p1, :cond_15

    const/4 p1, 0x0

    goto :goto_10

    :cond_15
    const/16 p1, 0x8

    :goto_10
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_11

    :catch_0
    move-exception p1

    .line 382
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 386
    :cond_16
    :goto_11
    invoke-static {v6}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 387
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->deleteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v5}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 388
    iput-boolean v8, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->updateLayout:Z

    :cond_17
    new-array p1, v7, [I

    .line 392
    invoke-virtual {p2, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 393
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_18

    .line 394
    sget-object v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "location[]={"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v2, p1, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ";"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v2, p1, v8

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    :cond_18
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->hideNonFamilyMenuItems()V

    .line 397
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    aget v1, p1, v6

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v2

    div-int/2addr v2, v7

    add-int/2addr v1, v2

    aget p1, p1, v8

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    div-int/2addr p2, v7

    add-int/2addr p1, p2

    invoke-direct {p0, v0, v1, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)Z

    return-void
.end method

.method public showMenu(II)V
    .locals 0

    return-void
.end method
