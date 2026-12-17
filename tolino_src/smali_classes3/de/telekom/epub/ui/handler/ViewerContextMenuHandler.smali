.class public Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;
.super Ljava/lang/Object;
.source "ViewerContextMenuHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$OnDictionaryButtonClickListener;,
        Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;,
        Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private addHighlightButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private addNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private final basicViewerActivity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field private final contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private currentPositionX:I

.field private currentPositionY:I

.field private deleteHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private dictionaryButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

.field private final documentLanguage:Ljava/lang/String;

.field private editHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

.field private initialized:Z

.field private menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

.field private final pkDeliverable:J

.field private rootView:Landroid/view/View;

.field strSelectedText:Ljava/lang/String;

.field private wordbookButton:Lde/telekom/epub/ui/views/MenuSliderButton;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 183
    const-class v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/views/ContextMenu;Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V
    .locals 1

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 190
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->initialized:Z

    if-eqz p2, :cond_1

    .line 208
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 209
    iput-object p5, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->rootView:Landroid/view/View;

    .line 210
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->basicViewerActivity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 211
    iput-object p3, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->documentLanguage:Ljava/lang/String;

    if-eqz p4, :cond_0

    .line 214
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->pkDeliverable:J

    goto :goto_0

    :cond_0
    const-wide/16 p1, -0x1

    .line 216
    iput-wide p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->pkDeliverable:J

    :goto_0
    return-void

    .line 206
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "contextMenu is not allowed to be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/activities/BasicViewerActivity;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->basicViewerActivity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->wordbookButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)J
    .locals 2

    .line 29
    iget-wide v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->pkDeliverable:J

    return-wide v0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Landroid/view/View;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->documentLanguage:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addHighlightButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->editHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->deleteHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    return-object p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    return-object p1
.end method

.method private initContextMenuButtons(Landroid/content/Context;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;)V
    .locals 2

    .line 268
    new-instance v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->rootView:Landroid/view/View;

    invoke-direct {v0, p1, p0, p2, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;Landroid/view/View;)V

    iput-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    .line 269
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    .line 270
    new-instance p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;)V

    .line 271
    iget-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v0, 0x7f0806ad

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 272
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    iget-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v0, 0x7f0806b1

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addHighlightButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 275
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    iget-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v0, 0x7f0806ae

    .line 278
    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->deleteHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 279
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    iget-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v0, 0x7f0806b0

    .line 282
    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->editHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 283
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    iget-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v0, 0x7f0806b2

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->wordbookButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 286
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 288
    iget-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v0, 0x7f0806af

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 289
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showButtonsCreateMode(Z)V
    .locals 7

    .line 341
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->deleteHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->editHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 343
    iget-wide v2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->pkDeliverable:J

    const/4 v0, 0x0

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    .line 344
    iget-object v2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addHighlightButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 345
    iget-object v2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    # Hidden: remove the Write note option from the reader selection menu.
    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    goto :goto_0

    .line 347
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addHighlightButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 348
    iget-object v2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    :goto_0
    if-eqz p1, :cond_1

    .line 356
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 357
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->wordbookButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    goto :goto_1

    .line 363
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 364
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->wordbookButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 368
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    return-void
.end method

.method private showButtonsEditMode()V
    .locals 2

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->deleteHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->editHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 375
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addHighlightButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 376
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->addNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 378
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->wordbookButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public cleanupDictionary()V
    .locals 1

    .line 222
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    .line 223
    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->cleanup()V

    :cond_0
    return-void
.end method

.method public getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;
    .locals 1

    .line 229
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    return-object v0
.end method

.method public handleStatusbarIsShowing(Z)V
    .locals 1

    .line 234
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->basicViewerActivity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    return-void
.end method

.method public hideContextMenu()Z
    .locals 2

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hitTest(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/ContextMenu;->hitTest(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public initContextMenu(Landroid/content/Context;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;)V
    .locals 1

    .line 258
    iget-boolean v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->initialized:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 261
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->initialized:Z

    .line 262
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->initContextMenuButtons(Landroid/content/Context;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;)V

    .line 263
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->requestLayout()V

    return-void
.end method

.method public isContextMenuVisible()Z
    .locals 1

    .line 294
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEditNoteScreenShown()Z
    .locals 1

    .line 336
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->isEditNoteScreenShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInDictionaryMode()Z
    .locals 1

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLanguageSelectionDialogShown()Z
    .locals 1

    .line 304
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isLanguageSelectionDialogShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public persistSettings()V
    .locals 1

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    .line 310
    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->persitSettings()V

    :cond_0
    return-void
.end method

.method public resetDictionaryManager()V
    .locals 2

    .line 316
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    .line 317
    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->resetDictionaryManager()V

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->setInDictMode(Z)V

    :cond_0
    return-void
.end method

.method public resetHighlightChangeListener()V
    .locals 2

    .line 324
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->setChangeListener(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;)V

    return-void
.end method

.method public resumeSearch()V
    .locals 3

    .line 329
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    .line 330
    new-instance v1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->resumeSearch(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    :cond_0
    return-void
.end method

.method public showContextMenu(IILandroid/graphics/Rect;Z)Z
    .locals 7

    .line 383
    iput p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->currentPositionX:I

    .line 384
    iput p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->currentPositionY:I

    .line 386
    invoke-direct {p0, p4}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showButtonsCreateMode(Z)V

    .line 387
    iget-object p4, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p4}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 389
    iget-object p4, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p4}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object p4

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 390
    iget-object p4, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p4}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object p4

    const/16 v1, 0x8

    invoke-virtual {p4, v1}, Landroid/view/View;->setVisibility(I)V

    .line 391
    iget-object p4, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p4, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    .line 393
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move-object v5, p3

    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1
.end method

.method public showContextMenuForEdit(IILandroid/graphics/Rect;Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 7

    .line 398
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanComment;->hasSetCommentToHighlight()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 399
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->editHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const v1, 0x7f0e05ec

    .line 400
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(I)V

    .line 401
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->deleteHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const v1, 0x7f0e05e9

    .line 402
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(I)V

    goto :goto_0

    .line 404
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->editHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const v1, 0x7f0e05ed

    .line 405
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(I)V

    .line 406
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->deleteHighlightNoteButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const v1, 0x7f0e05ea

    .line 407
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(I)V

    .line 409
    :goto_0
    iput p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->currentPositionX:I

    .line 410
    iput p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->currentPositionY:I

    .line 412
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showButtonsEditMode()V

    .line 413
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    const/4 p2, 0x1

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->hideMenu(ZZ)V

    .line 414
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->setFieldsForEdit(Lde/telekom/epub/business/beans/BeanComment;)V

    .line 416
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 417
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 418
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 419
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->notifyHandleChanged()V

    .line 420
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->notifyContentChanged()V

    .line 421
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    .line 422
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    iget v2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->currentPositionX:I

    iget v3, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->currentPositionY:I

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v5, p3

    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    .line 423
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->invalidate()V

    return-void
.end method

.method public showNoteMenuForEdit(Lde/telekom/epub/business/beans/BeanComment;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;)V
    .locals 1

    .line 428
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->setFieldsForEdit(Lde/telekom/epub/business/beans/BeanComment;)V

    .line 429
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->setChangeListener(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;)V

    .line 430
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->highlightButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    const/4 p2, 0x1

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->showMenu(ZZ)V

    return-void
.end method

.method public startDictionarySearch()Z
    .locals 1

    .line 435
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 436
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->dictionaryButtonHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
