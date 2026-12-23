.class public Lde/telekom/epub/ui/activities/NativeReaderActivity;
.super Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.source "NativeReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;,
        Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;,
        Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;
    }
.end annotation


# static fields
.field private static final FONTS_PER_PAGE:I = 0x14

.field private static final HANDLE_HIT_RADIUS:I = 0x22

.field private static final HYPH_LANG_IDS:[Ljava/lang/String;

.field private static final HYPH_LANG_LABELS:[Ljava/lang/String;

.field private static final INDENT_STEPS:[I

.field private static final LONG_PRESS_MS:I = 0x1c2

.field private static final PARA_STEPS:[I

.field private static final PREFS:Ljava/lang/String; = "native_reader_progress"

.field private static final READER_PREFS:Ljava/lang/String; = "native_reader_prefs"

.field private static final TAG:Ljava/lang/String; = "TOLINO_NATIVE"


# instance fields
.field private activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

.field private blackFlashSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private bookPath:Ljava/lang/String;

.field private chapterRefreshSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private contrastBar:Landroid/widget/SeekBar;

.field private volatile contrastIndex:I

.field private coverBitmap:Landroid/graphics/Bitmap;

.field private coverH:I

.field private coverW:I

.field private currentPage0:I

.field private customizeShowListenerSet:Z

.field private customizeUpdating:Z

.field private volatile darkMode:Z

.field private darkSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private destroyed:Z

.field private dictDownloadBusy:Z

.field private downX:F

.field private downY:F

.field private dragAnchorX:I

.field private dragAnchorY:I

.field private dragMode:I

.field private embeddedStyleOn:Z

.field private embeddedSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

.field private firstIndentPct:I

.field private fontDialogButtons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/views/TelekomRadioButton;",
            ">;"
        }
    .end annotation
.end field

.field private fontDialogClickListener:Landroid/view/View$OnClickListener;

.field private fontDialogGrid:Landroid/widget/LinearLayout;

.field private fontDialogMoreButtons:Ljava/util/List;

.field private fontDialogNames:[Ljava/lang/String;

.field private fontDialogPage2:Landroid/view/View;

.field private fontDialogPageLabel:Landroid/widget/TextView;

.field private fontDialogStockNames:[Ljava/lang/String;

.field private fontDialogSwitcher:Landroid/view/ViewGroup;

.field private fontDialogUserFonts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/UserFonts$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private fontLabelTypeface:Landroid/graphics/Typeface;

.field private fontPage1Height:I

.field private fontPageIndex:I

.field private hyphLang:Ljava/lang/String;

.field private hyphLangValue:Landroid/widget/TextView;

.field private hyphOn:Z

.field private hyphSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private final indentOptions:[Landroid/view/View;

.field private lastChapterIndex:I

.field private lastDragX:I

.field private lastDragY:I

.field private loadingOverlay:Landroid/view/View;

.field private loadingText:Landroid/widget/TextView;

.field private longPressFired:Z

.field private longPressRunnable:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field private opened:Z

.field private final pageCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private pageCount:I

.field private pageTurnsSinceRefresh:I

.field private pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

.field private pagesBar:Landroid/widget/SeekBar;

.field private pagesValue:Landroid/widget/TextView;

.field private final paraOptions:[Landroid/view/View;

.field private paraSpacingPct:I

.field private popupBodyView:Landroid/widget/TextView;

.field private popupLangDe:Landroid/widget/TextView;

.field private popupLangEn:Landroid/widget/TextView;

.field private popupLayer:Landroid/widget/FrameLayout;

.field private popupPanel:Landroid/widget/LinearLayout;

.field private popupScroll:Landroid/widget/ScrollView;

.field private popupSession:I

.field private popupTitleView:Landroid/widget/TextView;

.field private refreshBlackFlash:Z

.field private refreshEnabled:Z

.field private refreshEnabledSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private refreshEveryPages:I

.field private refreshOnChapter:Z

.field private renderH:I

.field private renderW:I

.field private requestGen:I

.field private selecting:Z

.field private selectionBar:Landroid/widget/LinearLayout;

.field private final selectionBoxes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private selectionGen:I

.field private selectionText:Ljava/lang/String;

.field private stockLabelTemplate:Landroid/widget/TextView;

.field private volatile tocList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation
.end field

.field private typographyUpdating:Z

.field private webviewBox:Landroid/widget/FrameLayout;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 106
    const-string v0, "en-GB"

    const-string v1, "de"

    const-string v2, "en-US"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_IDS:[Ljava/lang/String;

    .line 107
    const-string v0, "English (UK)"

    const-string v1, "Deutsch"

    const-string v2, "English (US)"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_LABELS:[Ljava/lang/String;

    .line 108
    const/16 v0, 0x96

    const/16 v1, 0xc8

    const/16 v2, 0x64

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->INDENT_STEPS:[I

    .line 109
    const/16 v0, 0x50

    const/16 v1, 0x78

    const/16 v2, 0x28

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->PARA_STEPS:[I

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;-><init>()V

    .line 88
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    .line 92
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphOn:Z

    .line 93
    const-string v1, "en-US"

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;

    .line 94
    const/4 v1, 0x0

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->firstIndentPct:I

    .line 95
    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraSpacingPct:I

    .line 96
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedStyleOn:Z

    .line 103
    const/4 v1, 0x3

    new-array v2, v1, [Landroid/view/View;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->indentOptions:[Landroid/view/View;

    .line 104
    new-array v2, v1, [Landroid/view/View;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraOptions:[Landroid/view/View;

    .line 118
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    .line 119
    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$1;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCache:Landroid/util/LruCache;

    .line 139
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 147
    const/16 v1, 0xf

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I

    .line 148
    const/4 v1, 0x6

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    .line 149
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    .line 151
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshBlackFlash:Z

    .line 153
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastChapterIndex:I

    .line 173
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionText:Ljava/lang/String;

    .line 174
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    .line 178
    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragX:I

    .line 179
    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragY:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/MotionEvent;)Z
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->handlePageTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/NativeReaderActivity;[BII)Landroid/graphics/Bitmap;
    .registers 4

    .line 81
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->toBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->postOpened(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->postError(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    return p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    return p0
.end method

.method static synthetic access$1502(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    return p1
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    return p0
.end method

.method static synthetic access$1602(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    return p1
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/util/List;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1702(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 81
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->parseToc(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z

    return p0
.end method

.method static synthetic access$1902(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z
    .registers 2

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    return-object p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastChapterIndex:I

    return p1
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeEpubEngine;)Lde/telekom/epub/ui/activities/NativeEpubEngine;
    .registers 2

    .line 81
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    return-object p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2202(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I

    return p1
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    return-object p0
.end method

.method static synthetic access$2302(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    .registers 2

    .line 81
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    return-object p1
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/util/LruCache;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCache:Landroid/util/LruCache;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    return-object p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveLastStyle(Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateChromeAndMenu()V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveProgress()V

    return-void
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncLastReadToLibrary(Z)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I

    return p0
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hideLoading()V

    return-void
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->doLookUp()V

    return-void
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->doTranslate()V

    return-void
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->doCopy()V

    return-void
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/activities/NativeReaderActivity;F)I
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$3602(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 2

    .line 81
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressRunnable:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$3702(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z
    .registers 2

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressFired:Z

    return p1
.end method

.method static synthetic access$3800(IILde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;)Z
    .registers 3

    .line 81
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pointNearBox(IILde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;Ljava/util/List;)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applySelection(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->restorePage(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/os/Handler;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$4100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/util/concurrent/ExecutorService;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$4200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I

    return p0
.end method

.method static synthetic access$4300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    return p0
.end method

.method static synthetic access$4400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    return p0
.end method

.method static synthetic access$4500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I

    return p0
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$4700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4800(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 81
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->switchTranslateTarget(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dismissPopup()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I

    return p0
.end method

.method static synthetic access$5000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/app/Dialog;
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I

    return p1
.end method

.method static synthetic access$5100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFontDialogPaddings(Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$5200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectTypographyRows(Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$5300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectDictionaryRow()V

    return-void
.end method

.method static synthetic access$5400(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setupFontSelectPage(Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$5500(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->resetFontSelectPage(Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$5600(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyUserFontLabel(Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$5700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/widget/TextView;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFittedFontLabel(Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$5802(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->firstIndentPct:I

    return p1
.end method

.method static synthetic access$5900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationInt(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I

    return p0
.end method

.method static synthetic access$6002(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraSpacingPct:I

    return p1
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I

    return p1
.end method

.method static synthetic access$6100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncTypographyUi()V

    return-void
.end method

.method static synthetic access$6200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V

    return-void
.end method

.method static synthetic access$6300()[Ljava/lang/String;
    .registers 1

    .line 81
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_IDS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$6400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$6402(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 81
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$6500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyUpdating:Z

    return p0
.end method

.method static synthetic access$6602(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z
    .registers 2

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphOn:Z

    return p1
.end method

.method static synthetic access$6700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;Z)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$6802(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z
    .registers 2

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedStyleOn:Z

    return p1
.end method

.method static synthetic access$6900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->closeFontDialog()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/NativeReaderActivity;II)Landroid/graphics/Bitmap;
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getCoverBitmap(II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$7000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDictionariesPopup()V

    return-void
.end method

.method static synthetic access$7100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFontSelectHeight(Z)V

    return-void
.end method

.method static synthetic access$7200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    return p0
.end method

.method static synthetic access$7208(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 3

    .line 81
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    return v0
.end method

.method static synthetic access$7210(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 3

    .line 81
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    return v0
.end method

.method static synthetic access$7300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildFontSelectPage(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$7400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)[Ljava/lang/String;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$7500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearUserFontPref()V

    return-void
.end method

.method static synthetic access$7600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDownloadDictionariesPopup()V

    return-void
.end method

.method static synthetic access$7700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->startDictionaryDownload(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V

    return-void
.end method

.method static synthetic access$7802(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z
    .registers 2

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dictDownloadBusy:Z

    return p1
.end method

.method static synthetic access$7900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->postRender(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V

    return-void
.end method

.method static synthetic access$8000(Lde/telekom/epub/ui/activities/NativeReaderActivity;IZZ)V
    .registers 4

    .line 81
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->handlePageDisplay(IZZ)V

    return-void
.end method

.method static synthetic access$8100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->postSettings(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V

    return-void
.end method

.method static synthetic access$8200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectCustomization()V

    return-void
.end method

.method static synthetic access$8300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeUpdating:Z

    return p0
.end method

.method static synthetic access$8400(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setDarkModeEnabled(Z)V

    return-void
.end method

.method static synthetic access$8500(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setContrastIndex(I)V

    return-void
.end method

.method static synthetic access$8600(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setRefreshEnabled(Z)V

    return-void
.end method

.method static synthetic access$8700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesValue:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$8800(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    return p0
.end method

.method static synthetic access$8900(I)Ljava/lang/String;
    .registers 1

    .line 81
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesTitleText(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyLook(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$9000(III)I
    .registers 3

    .line 81
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clampInt(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$9100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I
    .registers 1

    .line 81
    iget p0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    return p0
.end method

.method static synthetic access$9102(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I
    .registers 2

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    return p1
.end method

.method static synthetic access$9200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setRefreshOnChapter(Z)V

    return-void
.end method

.method static synthetic access$9300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setRefreshBlackFlash(Z)V

    return-void
.end method

.method static synthetic access$9400(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestEinkFullRefresh(Z)V

    return-void
.end method

.method static synthetic access$9500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestEinkFullRefresh()V

    return-void
.end method

.method private addTranslateLanguageRow(ILjava/lang/String;)V
    .registers 13

    .line 1213
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1214
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1215
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1216
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1217
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1218
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1219
    const-string v4, "Translate to:"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1220
    const/high16 v4, -0x1000000

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1221
    const-string v4, "serif"

    invoke-static {v4, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1222
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v2, v1, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1223
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v5, v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1224
    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILjava/lang/String;)V

    const-string v2, "English"

    invoke-direct {p0, v2, v4, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangEn:Landroid/widget/TextView;

    .line 1227
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v9

    invoke-virtual {v1, v5, v6, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1228
    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$14;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$14;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILjava/lang/String;)V

    const-string p1, "Deutsch"

    invoke-direct {p0, p1, v4, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangDe:Landroid/widget/TextView;

    .line 1231
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {p1, p2, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1232
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangEn:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1233
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangDe:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1234
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p2, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1235
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getTranslateTarget()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshTranslateButtons(Ljava/lang/String;)V

    .line 1236
    return-void
.end method

.method private addTypographyOptionRow(Landroid/widget/LinearLayout;ILjava/lang/String;[I[Landroid/view/View;Z)Landroid/widget/LinearLayout;
    .registers 14

    .line 1566
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "dialog_font_settings_typo_option_row"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1567
    const/4 v1, 0x0

    if-nez v0, :cond_14

    return-object v1

    .line 1568
    :cond_14
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 1569
    instance-of v2, v0, Landroid/widget/LinearLayout;

    if-nez v2, :cond_22

    return-object v1

    .line 1570
    :cond_22
    check-cast v0, Landroid/widget/LinearLayout;

    .line 1571
    const/high16 v1, 0x41f00000    # 30.0f

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v4

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1572
    const-string v2, "tolino_typo_row"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1573
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v4, 0x2

    if-lt v2, v4, :cond_87

    .line 1574
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1575
    instance-of v4, v2, Landroid/widget/TextView;

    if-eqz v4, :cond_55

    .line 1576
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1577
    invoke-virtual {v2, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1579
    :cond_55
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1580
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_87

    .line 1581
    check-cast v1, Landroid/view/ViewGroup;

    .line 1582
    nop

    :goto_61
    const/4 v2, 0x3

    if-ge v3, v2, :cond_87

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v3, v2, :cond_87

    .line 1583
    nop

    .line 1584
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1585
    invoke-virtual {v2, p3}, Landroid/view/View;->setClickable(Z)V

    .line 1586
    invoke-virtual {v2, p3}, Landroid/view/View;->setFocusable(Z)V

    .line 1587
    const-string v4, "tolino_typo_option"

    invoke-virtual {v2, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1588
    new-instance v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;

    invoke-direct {v4, p0, p4, v3, p6}, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;[IIZ)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1602
    aput-object v2, p5, v3

    .line 1582
    add-int/lit8 v3, v3, 0x1

    goto :goto_61

    .line 1606
    :cond_87
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42600000    # 56.0f

    invoke-direct {p0, p4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p4

    const/4 p5, -0x1

    invoke-direct {p3, p5, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1607
    return-object v0
.end method

.method private static alignName(Lde/telekom/epub/ui/types/TextAlignType;)Ljava/lang/String;
    .registers 3

    .line 364
    const-string v0, "none"

    if-nez p0, :cond_5

    return-object v0

    .line 366
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/TextAlignType;->name()Ljava/lang/String;

    move-result-object p0

    .line 367
    const-string v1, "JUSTIFY"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string p0, "justify"

    return-object p0

    .line 368
    :cond_14
    const-string v1, "LEFT"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const-string p0, "left"

    return-object p0

    .line 369
    :cond_1f
    const-string v1, "RIGHT"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string p0, "right"

    return-object p0

    .line 370
    :cond_2a
    const-string v1, "CENTER"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_36

    const-string p0, "center"
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_35

    return-object p0

    .line 371
    :catchall_35
    move-exception p0

    :cond_36
    nop

    .line 372
    return-object v0
.end method

.method private applyCurrentStyle()V
    .registers 12

    .line 2798
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 2799
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dismissPopup()V

    .line 2800
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z

    if-eqz v0, :cond_75

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    if-eqz v0, :cond_75

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z

    if-eqz v0, :cond_13

    goto :goto_75

    .line 2810
    :cond_13
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->readStyle()Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v4

    .line 2811
    iget v0, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_28

    iget v0, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I

    if-eq v0, v1, :cond_26

    goto :goto_28

    :cond_26
    const/4 v0, 0x0

    goto :goto_29

    :cond_28
    :goto_28
    const/4 v0, 0x1

    .line 2812
    :goto_29
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    if-lez v1, :cond_36

    iget v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    int-to-float v5, v5

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    int-to-float v1, v1

    div-float/2addr v5, v1

    goto :goto_38

    :cond_36
    const/4 v1, 0x0

    const/4 v5, 0x0

    .line 2813
    :goto_38
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    .line 2814
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 2815
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    if-eqz v1, :cond_5c

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    if-eqz v1, :cond_5c

    iget-object v1, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    if-eqz v1, :cond_5c

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->activeStyle:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    iget-object v9, v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    .line 2816
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c

    const/4 v2, 0x1

    goto :goto_5d

    :cond_5c
    nop

    .line 2817
    :goto_5d
    if-eqz v2, :cond_62

    const-string v1, "Changing font...\nPlease wait"

    goto :goto_64

    .line 2818
    :cond_62
    const-string v1, "Updating page...\nPlease wait"

    .line 2817
    :goto_64
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showLoading(Ljava/lang/String;)V

    .line 2819
    iget-object v9, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v10, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;

    move-object v1, v10

    move-object v2, p0

    move v3, v0

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity$40;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ZLde/telekom/epub/ui/activities/NativeReaderActivity$Style;FJI)V

    invoke-interface {v9, v10}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2866
    return-void

    .line 2801
    :cond_75
    :goto_75
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->readStyle()Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v0

    if-eqz v0, :cond_93

    .line 2802
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->readStyle()Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v0

    .line 2803
    iget v1, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I

    if-ne v1, v2, :cond_8b

    iget v1, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I

    if-eq v1, v2, :cond_93

    .line 2804
    :cond_8b
    iget v1, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I

    .line 2805
    iget v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I

    .line 2808
    :cond_93
    return-void
.end method

.method private applyFittedFontLabel(Landroid/widget/TextView;)V
    .registers 6

    .line 1500
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontLabelTypeface:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const-string v0, "serif"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontLabelTypeface:Landroid/graphics/Typeface;

    .line 1501
    :cond_d
    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontLabelTypeface:Landroid/graphics/Typeface;

    if-eq v0, v2, :cond_18

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1502
    :cond_18
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    const/high16 v2, 0x41f00000    # 30.0f

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v3, 0x3f19999a    # 0.6f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2f

    .line 1503
    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    goto :goto_2f

    .line 1505
    :catchall_2e
    move-exception p1

    :cond_2f
    :goto_2f
    nop

    .line 1506
    return-void
.end method

.method private applyFontDialogPaddings(Landroid/app/Dialog;)V
    .registers 10

    .line 1414
    const/high16 v0, 0x41f00000    # 30.0f

    :try_start_2
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v0

    .line 1415
    const-string v1, "font_settings_button_font_size_category_1_text"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1416
    const-string v2, "font_settings_button_font_size_category_9_text"

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 1417
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_3f

    .line 1418
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 1419
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v6

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v7

    invoke-virtual {v5, v0, v6, v0, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1420
    invoke-static {v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->zeroMargin(Landroid/view/View;Z)V

    .line 1421
    if-eqz v2, :cond_3f

    invoke-static {v2, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->zeroMargin(Landroid/view/View;Z)V

    .line 1423
    :cond_3f
    const-string v1, "font_settings_font_more_area"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1424
    if-eqz v1, :cond_8f

    .line 1425
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_70

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_70

    .line 1426
    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1427
    if-eqz v2, :cond_70

    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    invoke-virtual {v2}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 1429
    :cond_70
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_8f

    .line 1430
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1431
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v2

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v6

    invoke-virtual {v1, v0, v2, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1434
    :cond_8f
    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v5, "viewer_menu_font_lineheight_s"

    aput-object v5, v2, v4

    const-string v5, "viewer_menu_font_align_justify"

    aput-object v5, v2, v3

    const-string v3, "viewer_menu_font_frame_s"

    const/4 v5, 0x2

    aput-object v3, v2, v5

    .line 1435
    const/4 v3, 0x0

    :goto_a0
    if-ge v3, v1, :cond_ce

    .line 1436
    aget-object v5, v2, v3

    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 1437
    if-nez v5, :cond_af

    goto :goto_cb

    .line 1438
    :cond_af
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 1439
    if-nez v5, :cond_b8

    goto :goto_cb

    .line 1440
    :cond_b8
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 1441
    if-eqz v5, :cond_cb

    invoke-virtual {v5}, Landroid/view/View;->getPaddingTop()I

    move-result v6

    invoke-virtual {v5}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    invoke-virtual {v5, v0, v6, v0, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 1435
    :cond_cb
    :goto_cb
    add-int/lit8 v3, v3, 0x1

    goto :goto_a0

    .line 1443
    :cond_ce
    const-string v1, "viewer_menu_font_reset_checkbox_layout"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1444
    if-eqz v1, :cond_f5

    .line 1445
    invoke-virtual {v1, v0, v4, v0, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1446
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1447
    instance-of v2, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_f5

    .line 1448
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1449
    const/high16 v2, 0x42600000    # 56.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 1450
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1451
    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1454
    :cond_f5
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_104

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_105

    :cond_104
    const/4 v0, 0x0

    .line 1455
    :goto_105
    if-eqz v0, :cond_10a

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->resizeFontDialogTexts(Landroid/view/View;)V

    .line 1456
    :cond_10a
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fitFontMoreLabel(Landroid/app/Dialog;)V
    :try_end_10d
    .catchall {:try_start_2 .. :try_end_10d} :catchall_10e

    .line 1459
    goto :goto_116

    .line 1457
    :catchall_10e
    move-exception p1

    .line 1458
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "font dialog padding failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1460
    :goto_116
    return-void
.end method

.method private applyFontSelectHeight(Z)V
    .registers 6

    .line 2199
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    if-eqz v0, :cond_7a

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPage2:Landroid/view/View;

    if-nez v1, :cond_a

    goto/16 :goto_7a

    .line 2200
    :cond_a
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 2201
    if-eqz v0, :cond_79

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-gtz v1, :cond_15

    goto :goto_79

    .line 2202
    :cond_15
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I

    if-gtz v1, :cond_1d

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I

    .line 2204
    :cond_1d
    if-eqz p1, :cond_66

    .line 2205
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result p1

    .line 2206
    if-gtz p1, :cond_31

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 2207
    :cond_31
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I

    if-lez v1, :cond_36

    goto :goto_47

    .line 2208
    :cond_36
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v2, 0x42f00000    # 120.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    .line 2209
    :goto_47
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPage2:Landroid/view/View;

    .line 2210
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 2211
    const/high16 v3, -0x80000000

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 2209
    invoke-virtual {v2, p1, v3}, Landroid/view/View;->measure(II)V

    .line 2212
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPage2:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    .line 2213
    if-gtz p1, :cond_61

    return-void

    .line 2214
    :cond_61
    if-le p1, v1, :cond_64

    goto :goto_65

    :cond_64
    move v1, p1

    .line 2215
    :goto_65
    goto :goto_68

    .line 2216
    :cond_66
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I

    .line 2218
    :goto_68
    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p1, v1, :cond_73

    .line 2219
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 2220
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2222
    :cond_73
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->requestLayout()V
    :try_end_78
    .catchall {:try_start_0 .. :try_end_78} :catchall_7b

    .line 2225
    goto :goto_83

    .line 2201
    :cond_79
    :goto_79
    return-void

    .line 2199
    :cond_7a
    :goto_7a
    return-void

    .line 2223
    :catchall_7b
    move-exception p1

    .line 2224
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "font select height failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2226
    :goto_83
    return-void
.end method

.method private applyLook(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 14

    .line 626
    if-eqz p1, :cond_48

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkMode:Z

    if-nez v0, :cond_7

    goto :goto_48

    .line 627
    :cond_7
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 628
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 629
    mul-int v10, v0, v9

    new-array v11, v10, [I

    .line 630
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, v11

    move v4, v0

    move v7, v0

    move v8, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 631
    const/4 p1, 0x0

    :goto_1f
    if-ge p1, v10, :cond_41

    .line 632
    aget v1, v11, p1

    .line 633
    shr-int/lit8 v2, v1, 0x10

    and-int/lit16 v2, v2, 0xff

    rsub-int v2, v2, 0xff

    .line 634
    shr-int/lit8 v3, v1, 0x8

    and-int/lit16 v3, v3, 0xff

    rsub-int v3, v3, 0xff

    .line 635
    and-int/lit16 v1, v1, 0xff

    rsub-int v1, v1, 0xff

    .line 636
    const/high16 v4, -0x1000000

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v2, v4

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    or-int/2addr v1, v2

    aput v1, v11, p1

    .line 631
    add-int/lit8 p1, p1, 0x1

    goto :goto_1f

    .line 638
    :cond_41
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v0, v9, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 626
    :cond_48
    :goto_48
    return-object p1
.end method

.method private applySelection(Ljava/lang/String;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[I>;)V"
        }
    .end annotation

    .line 1015
    if-eqz p1, :cond_4c

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4c

    if-eqz p2, :cond_4c

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4c

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-nez v0, :cond_19

    goto :goto_4c

    .line 1016
    :cond_19
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionText:Ljava/lang/String;

    .line 1017
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1018
    const/4 p1, 0x0

    :goto_25
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_39

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_25

    .line 1019
    :cond_39
    const/4 p1, 0x1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    .line 1020
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderView;->setSelection(Ljava/util/List;)V

    .line 1021
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->ensureSelectionBar()V

    .line 1022
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->positionSelectionBar(Ljava/util/List;)V

    .line 1023
    return-void

    .line 1015
    :cond_4c
    :goto_4c
    return-void
.end method

.method private applyStockFontButtonSize(Landroid/app/Dialog;Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/views/TelekomRadioButton;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2183
    if-nez p1, :cond_3

    return-void

    .line 2184
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2185
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    array-length v3, v0

    if-ge v2, v3, :cond_48

    .line 2186
    aget-object v3, v0, v2

    .line 2187
    const-string v4, "setFontFaceButtonSize"

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    goto :goto_45

    .line 2188
    :cond_1f
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 2189
    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_45

    aget-object v5, v4, v1

    invoke-virtual {v5, p2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_45

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_45

    .line 2190
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2191
    new-array v0, v6, [Ljava/lang/Object;

    aput-object p2, v0, v1

    aput-object p3, v0, v5

    invoke-virtual {v3, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2192
    return-void

    .line 2185
    :cond_45
    :goto_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 2195
    :cond_48
    return-void
.end method

.method private applyStockLightPaddings(Landroid/app/Dialog;)V
    .registers 8

    .line 3185
    :try_start_0
    const-string v0, "light_settings_extended_brightness_layout"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3186
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_11

    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hidePlainViewChildren(Landroid/view/View;)V

    .line 3187
    :cond_11
    const-string v0, "light_settings_brightness_subtitle"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3188
    if-eqz v0, :cond_4e

    .line 3189
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    const/high16 v3, 0x41f00000    # 30.0f

    if-eqz v1, :cond_2a

    .line 3190
    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 3192
    :cond_2a
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {v0, v1, v4, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 3193
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 3194
    instance-of v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_4e

    .line 3195
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 3196
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 3197
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 3198
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3201
    :cond_4e
    const-string v0, "light_settings_light_on_off_switch"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3202
    if-eqz v0, :cond_6f

    .line 3203
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 3204
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_6f

    .line 3205
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 3206
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 3207
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3210
    :cond_6f
    const-string v0, "light_settings_brightness_seekbar"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 3211
    if-eqz p1, :cond_99

    .line 3212
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 3213
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_99

    .line 3214
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 3215
    const-string v1, "application_light_slider_margin"

    const/16 v2, 0xa

    invoke-direct {p0, v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dimenPx(Ljava/lang/String;I)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 3216
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_99
    .catchall {:try_start_0 .. :try_end_99} :catchall_9a

    .line 3221
    :cond_99
    goto :goto_a2

    .line 3219
    :catchall_9a
    move-exception p1

    .line 3220
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "stock light padding failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3222
    :goto_a2
    return-void
.end method

.method private applySystemNightMode(Z)V
    .registers 9

    .line 2953
    const-string v0, "TOLINO_NATIVE"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_4
    const-string v3, "de.telekom.epub.application.ApplicationPreferencesManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 2954
    const-string v4, "setPrefNightmodeEnabled"

    new-array v5, v2, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->preferencesManager()Ljava/lang/Object;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_26

    .line 2957
    goto :goto_3d

    .line 2955
    :catchall_26
    move-exception v3

    .line 2956
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "night mode pref failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2959
    :goto_3d
    :try_start_3d
    const-string v3, "de.telekom.epub.utils.ScreenHelper"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 2960
    const-string v4, "setNightMode"

    new-array v5, v2, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v1

    const/4 v1, 0x0

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2961
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "system night mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_71
    .catchall {:try_start_3d .. :try_end_71} :catchall_72

    .line 2964
    goto :goto_89

    .line 2962
    :catchall_72
    move-exception p1

    .line 2963
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "night mode screen failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2965
    :goto_89
    return-void
.end method

.method private applyUserFontLabel(Landroid/app/Dialog;)V
    .registers 4

    .line 2133
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getUserFontFamily()Ljava/lang/String;

    move-result-object v0

    .line 2134
    if-eqz p1, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_d

    goto :goto_24

    .line 2136
    :cond_d
    :try_start_d
    const-string v1, "font_settings_font_more_label"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 2137
    instance-of v1, p1, Landroid/widget/TextView;

    if-eqz v1, :cond_22

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_20
    .catchall {:try_start_d .. :try_end_20} :catchall_21

    goto :goto_22

    .line 2138
    :catchall_21
    move-exception p1

    :cond_22
    :goto_22
    nop

    .line 2139
    return-void

    .line 2134
    :cond_24
    :goto_24
    return-void
.end method

.method static batteryState(Landroid/content/Context;)I
    .registers 6

    .line 409
    const/4 v0, -0x2

    :try_start_1
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 410
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    .line 411
    if-nez p0, :cond_10

    return v0

    .line 412
    :cond_10
    const-string v1, "level"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 413
    const-string v3, "scale"

    invoke-virtual {p0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 414
    const-string v4, "status"

    invoke-virtual {p0, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    .line 415
    if-ltz v1, :cond_41

    if-gtz v3, :cond_28

    goto :goto_41

    .line 416
    :cond_28
    int-to-float v1, v1

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float v1, v1, v4

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_42

    .line 417
    if-gez v0, :cond_36

    const/4 v0, 0x0

    .line 418
    :cond_36
    const/16 v1, 0x64

    if-le v0, v1, :cond_3c

    const/16 v0, 0x64

    .line 419
    :cond_3c
    const/4 v1, 0x2

    if-ne p0, v1, :cond_40

    return v2

    .line 420
    :cond_40
    return v0

    .line 415
    :cond_41
    :goto_41
    return v0

    .line 421
    :catchall_42
    move-exception p0

    .line 422
    return v0
.end method

.method private beginHandleDrag(I)V
    .registers 6

    .line 1102
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1103
    :cond_9
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    .line 1104
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragX:I

    .line 1105
    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragY:I

    .line 1106
    const/4 v0, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_2c

    .line 1107
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    .line 1108
    aget v3, p1, v3

    add-int/2addr v3, v2

    iput v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragAnchorX:I

    .line 1109
    aget v1, p1, v1

    aget p1, p1, v0

    add-int/2addr v1, p1

    div-int/2addr v1, v2

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragAnchorY:I

    .line 1110
    goto :goto_46

    .line 1111
    :cond_2c
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    .line 1112
    aget v3, p1, v2

    sub-int/2addr v3, v2

    iput v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragAnchorX:I

    .line 1113
    aget v1, p1, v1

    aget p1, p1, v0

    add-int/2addr v1, p1

    div-int/2addr v1, v2

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragAnchorY:I

    .line 1115
    :goto_46
    return-void
.end method

.method private bindFontButton(Landroid/app/Dialog;Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .registers 9

    .line 2073
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setVisibility(I)V

    .line 2074
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setSingleLine(Z)V

    .line 2075
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2076
    const/high16 v0, -0x1000000

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextColor(I)V

    .line 2077
    nop

    .line 2079
    const/4 v0, 0x0

    :try_start_14
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getUserfontsMap()Ljava/util/Map;

    move-result-object v1

    .line 2080
    if-eqz v1, :cond_23

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;
    :try_end_20
    .catchall {:try_start_14 .. :try_end_20} :catchall_22

    move-object v0, v1

    goto :goto_23

    .line 2081
    :catchall_22
    move-exception v1

    :cond_23
    :goto_23
    nop

    .line 2082
    if-nez v0, :cond_2c

    .line 2083
    :try_start_26
    invoke-static {p3}, Lde/telekom/epub/ui/types/FontType;->forDisplayString(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2b

    goto :goto_2c

    :catchall_2b
    move-exception v1

    .line 2085
    :cond_2c
    :goto_2c
    nop

    .line 2086
    if-eqz v0, :cond_50

    .line 2088
    :try_start_2f
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    .line 2089
    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_3d

    if-nez v2, :cond_3e

    move-object p3, v1

    goto :goto_3e

    .line 2090
    :catchall_3d
    move-exception v1

    :cond_3e
    :goto_3e
    nop

    .line 2092
    :try_start_3f
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    .line 2093
    if-eqz v1, :cond_4a

    invoke-virtual {p2, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_48
    .catchall {:try_start_3f .. :try_end_48} :catchall_49

    goto :goto_4a

    .line 2094
    :catchall_49
    move-exception v1

    :cond_4a
    :goto_4a
    nop

    .line 2095
    :try_start_4b
    invoke-direct {p0, p1, v0, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyStockFontButtonSize(Landroid/app/Dialog;Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/views/TelekomRadioButton;)V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_50

    :catchall_4f
    move-exception p1

    .line 2097
    :cond_50
    :goto_50
    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOrigText(Ljava/lang/String;)V

    .line 2098
    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 2099
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 2100
    nop

    .line 2101
    new-instance p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;

    invoke-direct {p1, p0, p5}, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2111
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogMoreButtons:Ljava/util/List;

    if-eqz p1, :cond_77

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    .line 2112
    :try_start_70
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogMoreButtons:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_75
    .catchall {:try_start_70 .. :try_end_75} :catchall_76

    goto :goto_77

    :catchall_76
    move-exception p1

    .line 2114
    :cond_77
    :goto_77
    return-void
.end method

.method private bindUserFontButton(Landroid/app/Dialog;Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .registers 7

    .line 2143
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setVisibility(I)V

    .line 2144
    const/4 p5, 0x1

    invoke-virtual {p2, p5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setSingleLine(Z)V

    .line 2145
    sget-object p5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2146
    const/high16 p5, -0x1000000

    invoke-virtual {p2, p5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextColor(I)V

    .line 2147
    const/high16 p5, 0x41c00000    # 24.0f

    invoke-virtual {p2, p1, p5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(IF)V

    .line 2148
    nop

    .line 2149
    iget-object p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    const/4 v0, 0x0

    if-eqz p5, :cond_42

    .line 2150
    nop

    :goto_1e
    iget-object p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p5

    if-ge p1, p5, :cond_42

    .line 2151
    iget-object p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    iget-object p5, p5, Lde/telekom/epub/ui/activities/UserFonts$Entry;->path:Ljava/lang/String;

    invoke-virtual {p5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_3f

    .line 2152
    iget-object p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    .line 2153
    goto :goto_43

    .line 2150
    :cond_3f
    add-int/lit8 p1, p1, 0x1

    goto :goto_1e

    .line 2157
    :cond_42
    move-object p1, v0

    :goto_43
    if-eqz p1, :cond_48

    iget-object p3, p1, Lde/telekom/epub/ui/activities/UserFonts$Entry;->display:Ljava/lang/String;

    goto :goto_51

    :cond_48
    new-instance p5, Ljava/io/File;

    invoke-direct {p5, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    .line 2158
    :goto_51
    if-eqz p1, :cond_57

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UserFonts;->typeface(Lde/telekom/epub/ui/activities/UserFonts$Entry;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 2159
    :cond_57
    if-eqz v0, :cond_5c

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2160
    :cond_5c
    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOrigText(Ljava/lang/String;)V

    .line 2161
    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 2162
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 2163
    nop

    .line 2164
    new-instance p3, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;

    invoke-direct {p3, p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/UserFonts$Entry;)V

    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2180
    return-void
.end method

.method private buildCustomizePanel(Landroid/widget/LinearLayout;)V
    .registers 15

    .line 3265
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3266
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3267
    const-string v2, "tolino_customize_panel"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 3269
    new-instance v2, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 3270
    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$45;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$45;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3276
    const-string v2, "Dark mode"

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {p0, v2, v3, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeToggleRow(Ljava/lang/String;Lde/telekom/epub/ui/views/TelekomSwitchButton;Z)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3278
    const-string v2, "Contrast / darkness"

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeSection(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3279
    const/16 v2, 0x38

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeCustomizeSeekBar(I)Landroid/widget/SeekBar;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    .line 3280
    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$46;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$46;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 3288
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeSeekBarParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3289
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3290
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const-string v4, "application_light_margin_subheadings"

    const/16 v5, 0xb

    invoke-direct {p0, v4, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dimenPx(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3292
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3293
    new-instance v3, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabledSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 3294
    new-instance v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$47;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$47;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3300
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3301
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3302
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3303
    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    const/high16 v8, 0x41e00000    # 28.0f

    invoke-direct {p0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v7, v2, v8, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3304
    iget v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    invoke-static {v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesTitleText(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeLabel(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesValue:Landroid/widget/TextView;

    .line 3305
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3306
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesValue:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3307
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabledSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42900000    # 72.0f

    invoke-direct {p0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v11

    const/high16 v12, 0x42600000    # 56.0f

    invoke-direct {p0, v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v12

    invoke-direct {v8, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3308
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3309
    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeCustomizeSeekBar(I)Landroid/widget/SeekBar;

    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesBar:Landroid/widget/SeekBar;

    .line 3310
    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v3, v7}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 3325
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeSeekBarParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 3326
    iget v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {p0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    sub-int/2addr v7, v8

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3327
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3329
    new-instance v3, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterRefreshSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 3330
    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$49;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$49;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v3, v7}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3336
    const-string v3, "Refresh on chapter change"

    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterRefreshSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {p0, v3, v7, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeToggleRow(Ljava/lang/String;Lde/telekom/epub/ui/views/TelekomSwitchButton;Z)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3338
    new-instance v3, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->blackFlashSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 3339
    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$50;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$50;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v3, v7}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3345
    const-string v3, "Black flash"

    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->blackFlashSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {p0, v3, v7, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeToggleRow(Ljava/lang/String;Lde/telekom/epub/ui/views/TelekomSwitchButton;Z)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3347
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3348
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3349
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3350
    invoke-direct {p0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {p0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v4, v7, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3351
    const-string v4, "Clear ghosting"

    invoke-direct {p0, v4, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeActionButton(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 3352
    const-string v6, "Refresh now"

    invoke-direct {p0, v6, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeActionButton(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 3353
    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$51;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$51;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3359
    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$52;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$52;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3365
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3366
    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3367
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3368
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3369
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3371
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3372
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncCustomizeUi()V

    .line 3373
    return-void
.end method

.method private buildFontSelectPage(Landroid/view/View$OnClickListener;)V
    .registers 22

    .line 2022
    move-object/from16 v7, p0

    :try_start_2
    iget-object v0, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogGrid:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_159

    iget-object v0, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;

    if-nez v0, :cond_c

    goto/16 :goto_159

    .line 2023
    :cond_c
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;

    move-result-object v8

    .line 2024
    nop

    .line 2025
    const-string v0, "currentFontSettings"

    invoke-static {v8, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFieldValue(Landroid/app/Dialog;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2026
    instance-of v1, v0, Lde/telekom/epub/ui/utils/DocumentFontSettings;
    :try_end_19
    .catchall {:try_start_2 .. :try_end_19} :catchall_15a

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    .line 2028
    :try_start_1c
    check-cast v0, Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    .line 2029
    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_2b

    goto :goto_2a

    :cond_29
    move-object v0, v2

    .line 2030
    :goto_2a
    goto :goto_2d

    :catchall_2b
    move-exception v0

    .line 2032
    :cond_2c
    move-object v0, v2

    :goto_2d
    :try_start_2d
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getUserFontFamily()Ljava/lang/String;

    move-result-object v9

    .line 2033
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_38

    move-object v0, v2

    .line 2034
    :cond_38
    iget-object v1, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogGrid:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2035
    iget v1, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    const/16 v10, 0x14

    mul-int/lit8 v11, v1, 0x14

    .line 2036
    iget-object v1, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;

    array-length v1, v1

    sub-int/2addr v1, v11

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 2037
    add-int/lit8 v1, v12, 0x1

    const/4 v13, 0x2

    div-int/lit8 v14, v1, 0x2

    .line 2038
    const/4 v15, 0x0

    const/4 v6, 0x0

    :goto_52
    if-ge v6, v14, :cond_127

    .line 2039
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2040
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2041
    const/16 v1, 0x10

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2042
    const/4 v4, 0x0

    :goto_62
    if-ge v4, v13, :cond_10c

    .line 2043
    mul-int/lit8 v1, v6, 0x2

    add-int/2addr v1, v4

    .line 2044
    if-ge v1, v12, :cond_e8

    iget-object v2, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogButtons:Ljava/util/ArrayList;

    if-eqz v2, :cond_e8

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_e8

    .line 2045
    iget-object v2, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogButtons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomRadioButton;

    .line 2046
    iget-object v3, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;

    add-int/2addr v1, v11

    aget-object v3, v3, v1

    .line 2047
    if-eqz v3, :cond_ab

    const-string v1, "user://"

    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ab

    .line 2048
    const/4 v1, 0x7

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v1, p0

    move-object/from16 v17, v2

    const/high16 v3, 0x3f800000    # 1.0f

    move-object v2, v8

    const/high16 v10, 0x42680000    # 58.0f

    const/high16 v13, 0x3f800000    # 1.0f

    move-object/from16 v3, v17

    move/from16 v18, v4

    move-object/from16 v4, v16

    move-object/from16 v19, v5

    move-object v5, v9

    move/from16 v16, v6

    move-object/from16 v6, p1

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bindUserFontButton(Landroid/app/Dialog;Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    goto :goto_c3

    .line 2047
    :cond_ab
    move-object/from16 v17, v2

    move/from16 v18, v4

    move-object/from16 v19, v5

    move/from16 v16, v6

    const/high16 v10, 0x42680000    # 58.0f

    const/high16 v13, 0x3f800000    # 1.0f

    .line 2050
    move-object/from16 v1, p0

    move-object v2, v8

    move-object v4, v3

    move-object/from16 v3, v17

    move-object v5, v0

    move-object/from16 v6, p1

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bindFontButton(Landroid/app/Dialog;Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 2052
    :goto_c3
    invoke-virtual/range {v17 .. v17}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_d7

    invoke-virtual/range {v17 .. v17}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    move-object/from16 v2, v17

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_d9

    :cond_d7
    move-object/from16 v2, v17

    .line 2053
    :goto_d9
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {v1, v15, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v3, v19

    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2054
    goto :goto_102

    .line 2044
    :cond_e8
    move/from16 v18, v4

    move-object v3, v5

    move/from16 v16, v6

    const/high16 v10, 0x42680000    # 58.0f

    const/high16 v13, 0x3f800000    # 1.0f

    .line 2055
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2056
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {v2, v15, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2042
    :goto_102
    add-int/lit8 v4, v18, 0x1

    move-object v5, v3

    move/from16 v6, v16

    const/16 v10, 0x14

    const/4 v13, 0x2

    goto/16 :goto_62

    .line 2059
    :cond_10c
    move-object v3, v5

    move/from16 v16, v6

    const/high16 v10, 0x42680000    # 58.0f

    iget-object v1, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogGrid:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 2060
    invoke-direct {v7, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2059
    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2038
    add-int/lit8 v6, v16, 0x1

    const/16 v10, 0x14

    const/4 v13, 0x2

    goto/16 :goto_52

    .line 2062
    :cond_127
    iget-object v0, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPageLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_158

    .line 2063
    iget-object v1, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;

    array-length v1, v1

    const/16 v2, 0x14

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    div-int/2addr v1, v2

    .line 2064
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Page "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v7, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_158
    .catchall {:try_start_2d .. :try_end_158} :catchall_15a

    .line 2068
    :cond_158
    goto :goto_162

    .line 2022
    :cond_159
    :goto_159
    return-void

    .line 2066
    :catchall_15a
    move-exception v0

    .line 2067
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "build font select page failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2069
    :goto_162
    return-void
.end method

.method private cancelLongPress()V
    .registers 3

    .line 1070
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_c

    .line 1071
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1072
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressRunnable:Ljava/lang/Runnable;

    .line 1074
    :cond_c
    return-void
.end method

.method private chapterIndexForPage(I)I
    .registers 8

    .line 2689
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 2690
    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_2c

    .line 2691
    :cond_c
    nop

    .line 2692
    const/4 v2, 0x0

    :goto_e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_2b

    .line 2693
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage()D

    move-result-wide v3

    .line 2694
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v4, v3

    .line 2695
    if-gt v4, p1, :cond_2b

    .line 2692
    add-int/lit8 v2, v1, 0x1

    move v5, v2

    move v2, v1

    move v1, v5

    goto :goto_e

    .line 2698
    :cond_2b
    return v2

    .line 2690
    :cond_2c
    :goto_2c
    return v1
.end method

.method private static clampInt(III)I
    .registers 3

    .line 2921
    if-ge p0, p1, :cond_4

    move p0, p1

    goto :goto_7

    :cond_4
    if-le p0, p2, :cond_7

    move p0, p2

    :cond_7
    :goto_7
    return p0
.end method

.method private clearSelection()V
    .registers 3

    .line 1026
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_16

    .line 1027
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_17

    :cond_16
    return-void

    .line 1028
    :cond_17
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    .line 1029
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I

    .line 1030
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionText:Ljava/lang/String;

    .line 1031
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1032
    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    .line 1033
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-eqz v0, :cond_32

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NativeReaderView;->clearSelection()V

    .line 1034
    :cond_32
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3b

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1035
    :cond_3b
    return-void
.end method

.method private clearUserFontPref()V
    .registers 4

    .line 2127
    const-string v0, ""

    :try_start_2
    const-string v1, "native_reader_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "user_font"

    .line 2128
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "user_font_path"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_1d

    goto :goto_1e

    .line 2129
    :catchall_1d
    move-exception v0

    :goto_1e
    nop

    .line 2130
    return-void
.end method

.method private closeFontDialog()V
    .registers 4

    .line 2285
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;

    move-result-object v0

    .line 2286
    if-eqz v0, :cond_21

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_21

    .line 2287
    :cond_d
    const-string v1, "viewer_menu_context_menu_font_close_button"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 2288
    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    goto :goto_20

    .line 2289
    :cond_1d
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_22

    .line 2292
    :goto_20
    goto :goto_2a

    .line 2286
    :cond_21
    :goto_21
    return-void

    .line 2290
    :catchall_22
    move-exception v0

    .line 2291
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "close font dialog failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2293
    :goto_2a
    return-void
.end method

.method private collectFontButtons(Landroid/view/View;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/views/TelekomRadioButton;",
            ">;)V"
        }
    .end annotation

    .line 2009
    if-eqz p2, :cond_27

    if-nez p1, :cond_5

    goto :goto_27

    .line 2010
    :cond_5
    instance-of v0, p1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    if-eqz v0, :cond_f

    .line 2011
    check-cast p1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2012
    return-void

    .line 2014
    :cond_f
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_26

    .line 2015
    check-cast p1, Landroid/view/ViewGroup;

    .line 2016
    const/4 v0, 0x0

    :goto_16
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->collectFontButtons(Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 2018
    :cond_26
    return-void

    .line 2009
    :cond_27
    :goto_27
    return-void
.end method

.method private combinedFontNames([Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .line 1808
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    if-eqz v0, :cond_48

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_48

    .line 1809
    :cond_b
    array-length v0, p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    .line 1810
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1811
    nop

    :goto_1b
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_47

    .line 1812
    array-length v1, p1

    add-int/2addr v1, v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "user://"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/UserFonts$Entry;->path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    .line 1811
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 1814
    :cond_47
    return-object v0

    .line 1808
    :cond_48
    :goto_48
    return-object p1
.end method

.method static computeStyle(Landroid/content/Context;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    .registers 10

    .line 426
    const-string v0, "native_reader_prefs"

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    invoke-direct {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;-><init>()V

    .line 427
    const-string v2, "Droid Serif"

    iput-object v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    .line 428
    const/16 v2, 0x1f

    iput v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    .line 429
    const/16 v2, 0x64

    iput v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    .line 430
    const-string v3, "none"

    iput-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    .line 431
    const/4 v3, 0x1

    iput-boolean v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    .line 432
    const-string v4, "en-US"

    iput-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    .line 433
    const/4 v5, 0x0

    iput v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I

    .line 434
    iput v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    .line 435
    iput-boolean v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z

    .line 436
    iput v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->framePx:I

    .line 438
    :try_start_27
    invoke-virtual {p0, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 439
    const-string v7, "hyph_on"

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    .line 440
    const-string v7, "hyph_lang"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 441
    if-eqz v4, :cond_43

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_43

    iput-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    .line 442
    :cond_43
    sget-object v4, Lde/telekom/epub/ui/activities/NativeReaderActivity;->INDENT_STEPS:[I

    const-string v7, "first_indent"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v4, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->nearestOption([II)I

    move-result v4

    iput v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I

    .line 443
    sget-object v4, Lde/telekom/epub/ui/activities/NativeReaderActivity;->PARA_STEPS:[I

    const-string v7, "para_spacing"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v4, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->nearestOption([II)I

    move-result v4

    iput v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    .line 444
    const-string v4, "embedded_style"

    invoke-interface {v6, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z
    :try_end_67
    .catchall {:try_start_27 .. :try_end_67} :catchall_68

    goto :goto_69

    .line 445
    :catchall_68
    move-exception v4

    :goto_69
    nop

    .line 446
    :try_start_6a
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->faceName(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;
    :try_end_74
    .catchall {:try_start_6a .. :try_end_74} :catchall_75

    goto :goto_76

    :catchall_75
    move-exception v4

    .line 448
    :goto_76
    :try_start_76
    invoke-virtual {p0, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 449
    const-string v4, "user_font"

    const-string v6, ""

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 450
    if-eqz v0, :cond_8e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8e

    iput-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;
    :try_end_8c
    .catchall {:try_start_76 .. :try_end_8c} :catchall_8d

    goto :goto_8e

    .line 451
    :catchall_8d
    move-exception v0

    :cond_8e
    :goto_8e
    nop

    .line 453
    :try_start_8f
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    .line 454
    if-eqz v0, :cond_ab

    .line 455
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result v0

    .line 456
    if-lez v0, :cond_ab

    int-to-float v0, v0

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v0, v0, v4

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I
    :try_end_a9
    .catchall {:try_start_8f .. :try_end_a9} :catchall_aa

    goto :goto_ab

    .line 458
    :catchall_aa
    move-exception v0

    :cond_ab
    :goto_ab
    nop

    .line 460
    :try_start_ac
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v0

    .line 461
    if-eqz v0, :cond_c7

    .line 462
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v0

    .line 463
    const/4 v4, 0x0

    cmpl-float v4, v0, v4

    if-lez v4, :cond_c3

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v0, v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    :cond_c3
    iput v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I
    :try_end_c5
    .catchall {:try_start_ac .. :try_end_c5} :catchall_c6

    goto :goto_c7

    .line 465
    :catchall_c6
    move-exception v0

    :cond_c7
    :goto_c7
    nop

    .line 467
    :try_start_c8
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v0

    .line 468
    if-eqz v0, :cond_d6

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FrameSizeType;->toPixel()I

    move-result v0

    iput v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->framePx:I
    :try_end_d4
    .catchall {:try_start_c8 .. :try_end_d4} :catchall_d5

    goto :goto_d6

    .line 469
    :catchall_d5
    move-exception v0

    :cond_d6
    :goto_d6
    nop

    .line 470
    :try_start_d7
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->alignName(Lde/telekom/epub/ui/types/TextAlignType;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;
    :try_end_e1
    .catchall {:try_start_d7 .. :try_end_e1} :catchall_e2

    goto :goto_e3

    :catchall_e2
    move-exception p1

    .line 471
    :goto_e3
    iget p1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->framePx:I

    invoke-static {p1, v5}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 472
    nop

    .line 474
    :try_start_ea
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 475
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    :try_end_f4
    .catchall {:try_start_ea .. :try_end_f4} :catchall_14a

    .line 476
    :try_start_f4
    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_f6
    .catchall {:try_start_f4 .. :try_end_f6} :catchall_147

    .line 477
    :try_start_f6
    const-string v6, "window"

    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 478
    if-nez p0, :cond_102

    const/4 p0, 0x0

    goto :goto_106

    :cond_102
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 479
    :goto_106
    if-eqz p0, :cond_143

    .line 480
    new-instance v6, Landroid/graphics/Point;

    invoke-direct {v6}, Landroid/graphics/Point;-><init>()V
    :try_end_10d
    .catchall {:try_start_f6 .. :try_end_10d} :catchall_144

    .line 481
    :try_start_10d
    invoke-virtual {p0, v6}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V
    :try_end_110
    .catchall {:try_start_10d .. :try_end_110} :catchall_111

    goto :goto_112

    :catchall_111
    move-exception p0

    .line 482
    :goto_112
    :try_start_112
    iget p0, v6, Landroid/graphics/Point;->x:I

    if-lez p0, :cond_143

    iget p0, v6, Landroid/graphics/Point;->y:I

    if-lez p0, :cond_143

    .line 483
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le p0, v0, :cond_122

    const/4 p0, 0x1

    goto :goto_123

    :cond_122
    const/4 p0, 0x0

    :goto_123
    iget v0, v6, Landroid/graphics/Point;->x:I

    iget v7, v6, Landroid/graphics/Point;->y:I

    if-le v0, v7, :cond_12a

    goto :goto_12b

    :cond_12a
    const/4 v3, 0x0

    :goto_12b
    if-eq p0, v3, :cond_13b

    iget p0, v6, Landroid/graphics/Point;->x:I

    iget v0, v6, Landroid/graphics/Point;->y:I

    if-eq p0, v0, :cond_13b

    .line 484
    iget p0, v6, Landroid/graphics/Point;->x:I

    .line 485
    iget v0, v6, Landroid/graphics/Point;->y:I

    iput v0, v6, Landroid/graphics/Point;->x:I

    .line 486
    iput p0, v6, Landroid/graphics/Point;->y:I

    .line 488
    :cond_13b
    iget v5, v6, Landroid/graphics/Point;->x:I
    :try_end_13d
    .catchall {:try_start_112 .. :try_end_13d} :catchall_144

    .line 489
    :try_start_13d
    iget v4, v6, Landroid/graphics/Point;->y:I
    :try_end_13f
    .catchall {:try_start_13d .. :try_end_13f} :catchall_141

    move v2, v5

    goto :goto_143

    .line 492
    :catchall_141
    move-exception p0

    goto :goto_14c

    :cond_143
    :goto_143
    goto :goto_14d

    :catchall_144
    move-exception p0

    move v5, v2

    goto :goto_14c

    :catchall_147
    move-exception p0

    move v5, v2

    goto :goto_14b

    :catchall_14a
    move-exception p0

    :goto_14b
    const/4 v4, 0x0

    :goto_14c
    move v2, v5

    .line 493
    :goto_14d
    const/16 p0, 0xc8

    if-ge v2, p0, :cond_153

    const/16 v2, 0x2f6

    .line 494
    :cond_153
    if-ge v4, p0, :cond_157

    const/16 v4, 0x400

    .line 495
    :cond_157
    iput v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    .line 496
    iput v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    .line 497
    add-int/lit8 p0, p1, 0x18

    iput p0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    .line 498
    iput p0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    .line 499
    div-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0xc

    iput p1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    .line 500
    iput p1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    .line 501
    return-object v1
.end method

.method private createTextPopup(Ljava/lang/String;Ljava/lang/String;)I
    .registers 8

    .line 1343
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->openPopup(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, -0x1

    if-nez p1, :cond_8

    return v0

    .line 1344
    :cond_8
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupScroll:Landroid/widget/ScrollView;

    .line 1345
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    .line 1346
    const/high16 v1, -0x1000000

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1347
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    const-string v1, "serif"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1348
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {p1, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1349
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    const/high16 v1, 0x40800000    # 4.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1350
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1351
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupScroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1353
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupScroll:Landroid/widget/ScrollView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1355
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V

    .line 1356
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I

    return p1
.end method

.method private customizeLabel(Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 5

    .line 3134
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3135
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3136
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate()Landroid/widget/TextView;

    move-result-object p1

    .line 3137
    const/4 v0, 0x0

    if-eqz p1, :cond_1e

    .line 3138
    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3139
    invoke-virtual {p1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2c

    .line 3141
    :cond_1e
    const/high16 p1, -0x1000000

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3142
    const-string p1, "serif"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3144
    :goto_2c
    const/high16 p1, 0x41f00000    # 30.0f

    invoke-virtual {p2, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 3145
    return-object p2
.end method

.method private customizeSection(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .line 3149
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeLabel(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    .line 3150
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v0

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3151
    return-object p1
.end method

.method private customizeSeekBarParams()Landroid/widget/LinearLayout$LayoutParams;
    .registers 6

    .line 3247
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3249
    :try_start_7
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "application_light_slider_margin"

    const-string v3, "dimen"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 3250
    if-eqz v1, :cond_25

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_24

    goto :goto_25

    .line 3251
    :catchall_24
    move-exception v1

    :cond_25
    :goto_25
    nop

    .line 3252
    return-object v0
.end method

.method private customizeToggleRow(Ljava/lang/String;Lde/telekom/epub/ui/views/TelekomSwitchButton;Z)Landroid/widget/LinearLayout;
    .registers 8

    .line 3155
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3156
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3157
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3158
    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3159
    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeLabel(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p3, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3160
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42900000    # 72.0f

    invoke-direct {p0, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p3

    const/high16 v1, 0x42600000    # 56.0f

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-direct {p1, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3161
    return-object v0
.end method

.method private dimenPx(Ljava/lang/String;I)I
    .registers 6

    .line 3177
    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 3178
    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return p1

    .line 3179
    :catchall_19
    move-exception p1

    :cond_1a
    nop

    .line 3180
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p1

    return p1
.end method

.method private dismissPopup()V
    .registers 4

    .line 1379
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I

    .line 1380
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangEn:Landroid/widget/TextView;

    .line 1381
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangDe:Landroid/widget/TextView;

    .line 1382
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_18

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_18

    .line 1383
    :try_start_13
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_17

    goto :goto_18

    :catchall_17
    move-exception v1

    .line 1385
    :cond_18
    :goto_18
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    .line 1386
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    .line 1387
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    .line 1388
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    .line 1389
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupScroll:Landroid/widget/ScrollView;

    .line 1390
    return-void
.end method

.method private doCopy()V
    .registers 5

    .line 1147
    const-string v0, "TOLINO_NATIVE"

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionText:Ljava/lang/String;

    .line 1148
    if-eqz v1, :cond_4d

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_4d

    .line 1150
    :cond_d
    :try_start_d
    const-string v2, "clipboard"

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 1151
    const-string v3, "text"

    invoke-static {v3, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1152
    const-string v2, "Copied"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 1153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "copied chars="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catchall {:try_start_d .. :try_end_42} :catchall_43

    .line 1156
    goto :goto_49

    .line 1154
    :catchall_43
    move-exception v1

    .line 1155
    const-string v2, "copy failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1157
    :goto_49
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 1158
    return-void

    .line 1148
    :cond_4d
    :goto_4d
    return-void
.end method

.method private doLookUp()V
    .registers 5

    .line 1161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionText:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1162
    :goto_b
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    return-void

    .line 1163
    :cond_12
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 1164
    const-string v1, "Looking up\u2026"

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->createTextPopup(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1165
    if-gez v1, :cond_1e

    return-void

    .line 1166
    :cond_1e
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1199
    return-void
.end method

.method private doTranslate()V
    .registers 4

    .line 1202
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionText:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1203
    :goto_b
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    return-void

    .line 1204
    :cond_12
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 1205
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getTranslateTarget()Ljava/lang/String;

    move-result-object v1

    .line 1206
    const-string v2, "Translating\u2026"

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->createTextPopup(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 1207
    if-gez v2, :cond_22

    return-void

    .line 1208
    :cond_22
    invoke-direct {p0, v2, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->addTranslateLanguageRow(ILjava/lang/String;)V

    .line 1209
    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestTranslation(ILjava/lang/String;Ljava/lang/String;)V

    .line 1210
    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 324
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private ensureLoadingOverlay()V
    .registers 7

    .line 856
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    if-eqz v0, :cond_9

    goto :goto_5f

    .line 857
    :cond_9
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 858
    const-string v1, "Changing font...\nPlease wait"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 859
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 860
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 861
    const/4 v1, 0x0

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 862
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 863
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 864
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->panelBackground()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 865
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingText:Landroid/widget/TextView;

    .line 866
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    .line 867
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 868
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 870
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 871
    return-void

    .line 856
    :cond_5f
    :goto_5f
    return-void
.end method

.method private ensureSelectionBar()V
    .registers 10

    .line 890
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_a

    goto/16 :goto_ba

    .line 891
    :cond_a
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    .line 892
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 893
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->panelBackground()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 894
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 895
    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$6;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    const-string v2, "Look up"

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v2, v3, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    .line 898
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v1, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 899
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 900
    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 901
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 902
    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$7;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    const-string v7, "Translate"

    invoke-direct {p0, v7, v3, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    .line 905
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    invoke-virtual {v0, v7, v1, v8, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 906
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 907
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 908
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 909
    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$8;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    const-string v4, "Copy"

    invoke-direct {p0, v4, v3, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    .line 912
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 913
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 914
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 915
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 916
    const/high16 v3, 0x42500000    # 52.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 915
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 917
    return-void

    .line 890
    :cond_ba
    :goto_ba
    return-void
.end method

.method private static faceName(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;
    .registers 6

    .line 376
    const-string v0, ""

    const-string v1, "Droid Serif"

    if-nez p0, :cond_7

    return-object v1

    .line 377
    :cond_7
    nop

    .line 378
    nop

    .line 379
    :try_start_9
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_e

    goto :goto_10

    :catchall_e
    move-exception v2

    move-object v2, v0

    .line 380
    :goto_10
    :try_start_10
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_15

    goto :goto_17

    :catchall_15
    move-exception p0

    move-object p0, v0

    .line 381
    :goto_17
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v2, :cond_20

    move-object v4, v0

    goto :goto_21

    :cond_20
    move-object v4, v2

    :goto_21
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez p0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, p0

    :goto_2f
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 382
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 383
    const-string v0, "publisher"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_de

    const-string v0, "default"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4d

    goto/16 :goto_de

    .line 384
    :cond_4d
    const-string v0, "dyslex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string p0, "OpenDyslexicAlta"

    return-object p0

    .line 385
    :cond_58
    const-string v0, "atkinson"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_63

    const-string p0, "Atkinson Hyperlegible"

    return-object p0

    .line 386
    :cond_63
    const-string v0, "bitter"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6e

    const-string p0, "Bitter Pro"

    return-object p0

    .line 387
    :cond_6e
    const-string v0, "notosans"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_db

    const-string v0, "noto sans"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7f

    goto :goto_db

    .line 388
    :cond_7f
    const-string v0, "vollkorn"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8a

    const-string p0, "Vollkorn"

    return-object p0

    .line 389
    :cond_8a
    const-string v0, "ubuntu"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_95

    const-string p0, "Ubuntu"

    return-object p0

    .line 390
    :cond_95
    const-string v0, "texturina"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a0

    const-string p0, "Texturina"

    return-object p0

    .line 391
    :cond_a0
    const-string v0, "fira"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_ab

    const-string p0, "Fira Sans"

    return-object p0

    .line 392
    :cond_ab
    const-string v0, "droidserif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_da

    const-string v0, "droid serif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_bc

    goto :goto_da

    .line 393
    :cond_bc
    const-string v0, "droidsans"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d7

    const-string v0, "droid sans"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_cd

    goto :goto_d7

    .line 394
    :cond_cd
    if-eqz v2, :cond_d6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_d6

    return-object v2

    .line 395
    :cond_d6
    return-object v1

    .line 393
    :cond_d7
    :goto_d7
    const-string p0, "Droid Sans"

    return-object p0

    .line 392
    :cond_da
    :goto_da
    return-object v1

    .line 387
    :cond_db
    :goto_db
    const-string p0, "Noto Sans"

    return-object p0

    .line 383
    :cond_de
    :goto_de
    return-object v1
.end method

.method private findDialogField(Ljava/lang/String;)Landroid/app/Dialog;
    .registers 6

    .line 2267
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 2268
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_27

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_27

    .line 2270
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 2271
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2272
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2273
    instance-of v3, v2, Landroid/app/Dialog;

    if-eqz v3, :cond_21

    check-cast v2, Landroid/app/Dialog;
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_1d} :catch_20
    .catchall {:try_start_b .. :try_end_1d} :catchall_1e

    return-object v2

    .line 2275
    :catchall_1e
    move-exception p1

    .line 2276
    return-object v1

    .line 2274
    :catch_20
    move-exception v1

    .line 2277
    :cond_21
    nop

    .line 2278
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_4

    .line 2280
    :cond_27
    return-object v1
.end method

.method private static findFieldValue(Landroid/app/Dialog;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 2246
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2247
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 2248
    :goto_8
    if-eqz v1, :cond_24

    const-class v2, Ljava/lang/Object;

    if-eq v1, v2, :cond_24

    .line 2250
    :try_start_e
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 2251
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2252
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldException; {:try_start_e .. :try_end_1a} :catch_1d
    .catchall {:try_start_e .. :try_end_1a} :catchall_1b

    return-object p0

    .line 2254
    :catchall_1b
    move-exception p0

    .line 2255
    return-object v0

    .line 2253
    :catch_1d
    move-exception v2

    .line 2256
    nop

    .line 2257
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_8

    .line 2259
    :cond_24
    return-object v0
.end method

.method private findFontDialog()Landroid/app/Dialog;
    .registers 2

    .line 2263
    const-string v0, "fontSettingsDialog"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findDialogField(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method private fitFontMoreLabel(Landroid/app/Dialog;)V
    .registers 4

    .line 1482
    :try_start_0
    const-string v0, "font_settings_font_more_label"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 1483
    instance-of v0, p1, Landroid/widget/TextView;

    if-nez v0, :cond_f

    return-void

    .line 1484
    :cond_f
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontLabelTypeface:Landroid/graphics/Typeface;

    if-nez v0, :cond_1c

    const-string v0, "serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontLabelTypeface:Landroid/graphics/Typeface;

    .line 1485
    :cond_1c
    check-cast p1, Landroid/widget/TextView;

    .line 1486
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFittedFontLabel(Landroid/widget/TextView;)V

    .line 1487
    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$20;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$20;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2a

    .line 1495
    goto :goto_32

    .line 1493
    :catchall_2a
    move-exception p1

    .line 1494
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "fit font label failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1496
    :goto_32
    return-void
.end method

.method private declared-synchronized getCoverBitmap(II)Landroid/graphics/Bitmap;
    .registers 19

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    monitor-enter p0

    .line 554
    const/4 v3, 0x0

    if-lez v0, :cond_12c

    if-lez v2, :cond_12c

    :try_start_c
    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    if-nez v4, :cond_12

    goto/16 :goto_12c

    .line 555
    :cond_12
    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_28

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_28

    iget v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverW:I

    if-ne v4, v0, :cond_28

    iget v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverH:I

    if-ne v4, v2, :cond_28

    .line 556
    iget-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverBitmap:Landroid/graphics/Bitmap;
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_129

    monitor-exit p0

    return-object v0

    .line 559
    :cond_28
    :try_start_28
    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->getCoverImage()[B

    move-result-object v4

    .line 560
    if-eqz v4, :cond_11b

    array-length v5, v4

    const/16 v6, 0x8

    if-ge v5, v6, :cond_37

    goto/16 :goto_11b

    .line 561
    :cond_37
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 562
    const/4 v6, 0x1

    iput-boolean v6, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 563
    array-length v7, v4

    const/4 v8, 0x0

    invoke-static {v4, v8, v7, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 564
    iget v7, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 565
    iget v5, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 566
    if-lez v7, :cond_118

    if-gtz v5, :cond_4e

    goto/16 :goto_118

    .line 567
    :cond_4e
    const/4 v9, 0x1

    .line 568
    :goto_4f
    mul-int/lit8 v10, v9, 0x2

    div-int v11, v7, v10

    if-lt v11, v0, :cond_5b

    div-int v11, v5, v10

    if-lt v11, v2, :cond_5b

    move v9, v10

    goto :goto_4f

    .line 569
    :cond_5b
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 570
    iput v9, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 571
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v7, v5, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 572
    array-length v7, v4

    invoke-static {v4, v8, v7, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_6b
    .catchall {:try_start_28 .. :try_end_6b} :catchall_11e

    .line 573
    if-nez v4, :cond_6f

    monitor-exit p0

    return-object v3

    .line 574
    :cond_6f
    :try_start_6f
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 575
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 576
    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 577
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 578
    const/4 v11, -0x1

    invoke-virtual {v10, v11}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 579
    new-instance v11, Landroid/graphics/Paint;

    const/4 v12, 0x6

    invoke-direct {v11, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 580
    int-to-float v12, v0

    int-to-float v13, v5

    div-float v14, v12, v13

    int-to-float v15, v2

    int-to-float v3, v7

    div-float v6, v15, v3

    invoke-static {v14, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 581
    mul-float v13, v13, v6

    .line 582
    mul-float v3, v3, v6

    .line 583
    sub-float/2addr v12, v13

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v12, v12, v6

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 584
    sub-float/2addr v15, v3

    mul-float v15, v15, v6

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 585
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    add-int/2addr v13, v12

    invoke-static {v0, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 586
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 587
    if-lez v12, :cond_ce

    .line 588
    new-instance v14, Landroid/graphics/Rect;

    const/4 v15, 0x1

    invoke-direct {v14, v8, v8, v15, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15, v8, v8, v12, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v10, v4, v14, v15, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 590
    :cond_ce
    if-ge v13, v0, :cond_df

    .line 591
    new-instance v14, Landroid/graphics/Rect;

    add-int/lit8 v15, v5, -0x1

    invoke-direct {v14, v15, v8, v5, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15, v13, v8, v0, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v10, v4, v14, v15, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 593
    :cond_df
    if-lez v6, :cond_ef

    .line 594
    new-instance v14, Landroid/graphics/Rect;

    const/4 v15, 0x1

    invoke-direct {v14, v8, v8, v5, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15, v8, v8, v0, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v10, v4, v14, v15, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 596
    :cond_ef
    if-ge v3, v2, :cond_100

    .line 597
    new-instance v14, Landroid/graphics/Rect;

    add-int/lit8 v15, v7, -0x1

    invoke-direct {v14, v8, v15, v5, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15, v8, v3, v0, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v10, v4, v14, v15, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 599
    :cond_100
    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14, v8, v8, v5, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v12, v6, v13, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v10, v4, v14, v5, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 600
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 601
    iput-object v9, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverBitmap:Landroid/graphics/Bitmap;

    .line 602
    iput v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverW:I

    .line 603
    iput v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverH:I
    :try_end_116
    .catchall {:try_start_6f .. :try_end_116} :catchall_11e

    .line 604
    monitor-exit p0

    return-object v9

    .line 566
    :cond_118
    :goto_118
    monitor-exit p0

    const/4 v2, 0x0

    return-object v2

    .line 560
    :cond_11b
    :goto_11b
    monitor-exit p0

    const/4 v2, 0x0

    return-object v2

    .line 605
    :catchall_11e
    move-exception v0

    .line 606
    :try_start_11f
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "cover image failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_126
    .catchall {:try_start_11f .. :try_end_126} :catchall_129

    .line 607
    monitor-exit p0

    const/4 v2, 0x0

    return-object v2

    .line 553
    :catchall_129
    move-exception v0

    monitor-exit p0

    throw v0

    .line 554
    :cond_12c
    :goto_12c
    monitor-exit p0

    const/4 v2, 0x0

    return-object v2
.end method

.method private getId(Ljava/lang/String;)I
    .registers 5

    .line 320
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private getTranslateTarget()Ljava/lang/String;
    .registers 4

    .line 1280
    nop

    .line 1282
    const/4 v0, 0x0

    :try_start_2
    const-string v1, "native_reader_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "translate_lang"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_10

    goto :goto_11

    .line 1283
    :catchall_10
    move-exception v1

    :goto_11
    nop

    .line 1284
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 1285
    :cond_1a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 1286
    if-eqz v0, :cond_2e

    const-string v1, "de"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    move-object v0, v1

    goto :goto_30

    :cond_2e
    const-string v0, "en"

    .line 1288
    :cond_30
    :goto_30
    return-object v0
.end method

.method private getUserFontFamily()Ljava/lang/String;
    .registers 4

    .line 2118
    const-string v0, ""

    :try_start_2
    const-string v1, "native_reader_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "user_font"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_14

    .line 2119
    if-nez v1, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, v1

    :goto_13
    return-object v0

    .line 2120
    :catchall_14
    move-exception v1

    .line 2121
    return-object v0
.end method

.method private goToPage0(I)V
    .registers 10

    .line 2601
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z

    if-eqz v0, :cond_69

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    if-gtz v0, :cond_9

    goto :goto_69

    .line 2602
    :cond_9
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 2603
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dismissPopup()V

    .line 2604
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 2605
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    if-ne v4, p1, :cond_21

    return-void

    .line 2606
    :cond_21
    iput v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    .line 2607
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCache:Landroid/util/LruCache;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 2608
    if-eqz p1, :cond_52

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_52

    .line 2609
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-eqz v2, :cond_4b

    if-nez v4, :cond_43

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_43

    const/4 v3, 0x1

    goto :goto_44

    :cond_43
    const/4 v3, 0x0

    :goto_44
    add-int/lit8 v5, v4, 0x1

    iget v6, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    invoke-virtual {v2, p1, v3, v5, v6}, Lde/telekom/epub/ui/activities/NativeReaderView;->setPage(Landroid/graphics/Bitmap;ZII)V

    .line 2610
    :cond_4b
    invoke-direct {p0, v4, v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->handlePageDisplay(IZZ)V

    .line 2611
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateChromeAndMenu()V

    .line 2612
    return-void

    .line 2614
    :cond_52
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    add-int/lit8 v7, p1, 0x1

    iput v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    .line 2615
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 2616
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity$38;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;IJI)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2640
    return-void

    .line 2601
    :cond_69
    :goto_69
    return-void
.end method

.method private handlePageDisplay(IZZ)V
    .registers 7

    .line 3037
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I

    move-result p1

    .line 3038
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastChapterIndex:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_e

    if-eq p1, v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 3039
    :goto_f
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastChapterIndex:I

    .line 3040
    if-eqz p3, :cond_1b

    .line 3041
    if-eqz p2, :cond_17

    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I

    .line 3042
    :cond_17
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestEinkFullRefresh()V

    .line 3043
    return-void

    .line 3045
    :cond_1b
    if-nez p2, :cond_1e

    return-void

    .line 3046
    :cond_1e
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I

    add-int/2addr p1, v1

    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I

    .line 3047
    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    if-nez p2, :cond_28

    return-void

    .line 3048
    :cond_28
    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshOnChapter:Z

    if-eqz p2, :cond_2e

    if-nez v0, :cond_34

    :cond_2e
    iget p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    if-lez p2, :cond_39

    if-lt p1, p2, :cond_39

    .line 3050
    :cond_34
    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I

    .line 3051
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestEinkFullRefresh()V

    .line 3053
    :cond_39
    return-void
.end method

.method private handlePageTouch(Landroid/view/MotionEvent;)Z
    .registers 10

    .line 765
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->handleTopSwipe(Landroid/app/Activity;Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_11

    .line 766
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_10

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 767
    :cond_10
    return v1

    .line 769
    :cond_11
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->touchEnabled:Z

    if-nez v0, :cond_16

    return v1

    .line 770
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 771
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->isMenuVisible:Z

    if-eqz v2, :cond_24

    .line 772
    if-ne v0, v1, :cond_23

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeMenuInvisible()V

    .line 773
    :cond_23
    return v1

    .line 775
    :cond_24
    const/4 v2, 0x0

    if-nez v0, :cond_5c

    .line 776
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->downX:F

    .line 777
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->downY:F

    .line 778
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressFired:Z

    .line 779
    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    .line 780
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    if-eqz v0, :cond_50

    .line 781
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hitHandle(FF)I

    move-result v0

    .line 782
    if-eqz v0, :cond_50

    .line 783
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->cancelLongPress()V

    .line 784
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->beginHandleDrag(I)V

    .line 785
    return v1

    .line 788
    :cond_50
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->scheduleLongPress(FF)V

    .line 789
    return v1

    .line 791
    :cond_5c
    const/4 v3, 0x2

    if-ne v0, v3, :cond_a1

    .line 792
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    if-eqz v0, :cond_6f

    .line 793
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateHandleDrag(FF)V

    .line 794
    return v1

    .line 796
    :cond_6f
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressFired:Z

    if-nez v0, :cond_a0

    .line 797
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->downX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 798
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->downY:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 799
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_9d

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_a0

    :cond_9d
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->cancelLongPress()V

    .line 801
    :cond_a0
    return v1

    .line 803
    :cond_a1
    const/4 v3, 0x3

    if-ne v0, v3, :cond_aa

    .line 804
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->cancelLongPress()V

    .line 805
    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    .line 806
    return v1

    .line 808
    :cond_aa
    if-ne v0, v1, :cond_157

    .line 809
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->cancelLongPress()V

    .line 810
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    if-eqz v0, :cond_bb

    .line 811
    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I

    .line 812
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I

    add-int/2addr p1, v1

    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I

    .line 813
    return v1

    .line 815
    :cond_bb
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressFired:Z

    if-eqz v0, :cond_c2

    .line 816
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressFired:Z

    .line 817
    return v1

    .line 819
    :cond_c2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->downX:F

    sub-float/2addr v0, v3

    .line 820
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->downY:F

    sub-float/2addr v3, v4

    .line 821
    const/high16 v4, 0x42600000    # 56.0f

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/16 v5, 0x46

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 822
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    int-to-float v4, v4

    cmpl-float v5, v5, v4

    if-lez v5, :cond_115

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x3fc00000    # 1.5f

    mul-float v6, v6, v7

    cmpl-float v5, v5, v6

    if-lez v5, :cond_115

    .line 823
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    if-eqz p1, :cond_fc

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 824
    :cond_fc
    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_111

    .line 825
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->isAfterLastPage()Z

    move-result p1

    if-eqz p1, :cond_10d

    .line 826
    :try_start_107
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showRecommendations()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_10b

    goto :goto_114

    :catchall_10b
    move-exception p1

    goto :goto_114

    .line 828
    :cond_10d
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->nextPage()V

    goto :goto_114

    .line 831
    :cond_111
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->previousPage()V

    .line 833
    :goto_114
    return v1

    .line 835
    :cond_115
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v4

    if-gez v0, :cond_156

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v4

    if-gez v0, :cond_156

    .line 836
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    if-eqz v0, :cond_12d

    .line 837
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 838
    return v1

    .line 840
    :cond_12d
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-nez v0, :cond_132

    goto :goto_136

    :cond_132
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getWidth()I

    move-result v2

    .line 841
    :goto_136
    if-lez v2, :cond_13f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    int-to-float v0, v2

    div-float/2addr p1, v0

    goto :goto_141

    :cond_13f
    const/high16 p1, 0x3f000000    # 0.5f

    .line 842
    :goto_141
    const v0, 0x3ea3d70a    # 0.32f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_14c

    .line 843
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->previousPage()V

    goto :goto_156

    .line 844
    :cond_14c
    const v0, 0x3f2e147b    # 0.68f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_156

    .line 845
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->nextPage()V

    .line 848
    :cond_156
    :goto_156
    return v1

    .line 850
    :cond_157
    return v1
.end method

.method private handleY(I)I
    .registers 3

    .line 1081
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NativeReaderView;->getPageHeightPx()I

    move-result v0

    .line 1082
    :goto_a
    if-gtz v0, :cond_13

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I

    if-lez v0, :cond_11

    goto :goto_13

    :cond_11
    const/16 v0, 0x400

    .line 1083
    :cond_13
    :goto_13
    add-int/lit8 p1, p1, 0x2

    add-int/lit8 v0, v0, -0x10

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private hideLoading()V
    .registers 3

    .line 883
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 884
    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_e

    return-void

    .line 885
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 886
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "loading hidden"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 887
    return-void
.end method

.method private static hidePlainViewChildren(Landroid/view/View;)V
    .registers 5

    .line 3165
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_5

    return-void

    .line 3166
    :cond_5
    check-cast p0, Landroid/view/ViewGroup;

    .line 3167
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2d

    .line 3168
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 3169
    if-nez v1, :cond_15

    goto :goto_2a

    .line 3170
    :cond_15
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroid/view/View;

    if-ne v2, v3, :cond_23

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2a

    .line 3171
    :cond_23
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2a

    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hidePlainViewChildren(Landroid/view/View;)V

    .line 3167
    :cond_2a
    :goto_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 3173
    :cond_2d
    return-void
.end method

.method private hitHandle(FF)I
    .registers 15

    .line 1087
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_79

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_79

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-nez v0, :cond_12

    goto :goto_79

    .line 1088
    :cond_12
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 1089
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBoxes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 1090
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    aget v5, v0, v1

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewX(F)F

    move-result v3

    .line 1091
    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    const/4 v6, 0x3

    aget v0, v0, v6

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->handleY(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v5, v0}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewY(F)F

    move-result v0

    .line 1092
    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    const/4 v7, 0x2

    aget v8, v2, v7

    int-to-float v8, v8

    invoke-virtual {v5, v8}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewX(F)F

    move-result v5

    .line 1093
    iget-object v8, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    aget v2, v2, v6

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->handleY(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v8, v2}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewY(F)F

    move-result v2

    .line 1094
    sub-float v3, p1, v3

    float-to-double v8, v3

    sub-float v0, p2, v0

    float-to-double v10, v0

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    .line 1095
    sub-float/2addr p1, v5

    float-to-double v5, p1

    sub-float/2addr p2, v2

    float-to-double p1, p2

    invoke-static {v5, v6, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    .line 1096
    const-wide/high16 v2, 0x4041000000000000L    # 34.0

    cmpg-double v0, v8, v2

    if-gtz v0, :cond_73

    cmpg-double v0, v8, p1

    if-gtz v0, :cond_73

    return v4

    .line 1097
    :cond_73
    cmpg-double v0, p1, v2

    if-gtz v0, :cond_78

    return v7

    .line 1098
    :cond_78
    return v1

    .line 1087
    :cond_79
    :goto_79
    return v1
.end method

.method private static hyphLangLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1532
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sget-object v2, Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_IDS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_17

    .line 1533
    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    sget-object p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_LABELS:[Ljava/lang/String;

    aget-object p0, p0, v1

    return-object p0

    .line 1532
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1535
    :cond_17
    sget-object p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_LABELS:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0
.end method

.method private injectCustomization()V
    .registers 4

    .line 3088
    :try_start_0
    const-string v0, "inBookLightSettingsDialog"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findDialogField(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    .line 3089
    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_6a

    .line 3090
    :cond_f
    const-string v1, "light_settings_header_title"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 3091
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_24

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "Customization"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3092
    :cond_24
    const-string v1, "light_settings_nightmode_layout"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 3093
    if-eqz v1, :cond_35

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3094
    :cond_35
    const-string v1, "dialog_light_settings_root"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 3095
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-nez v2, :cond_44

    return-void

    .line 3096
    :cond_44
    check-cast v1, Landroid/widget/LinearLayout;

    .line 3097
    const-string v2, "tolino_customize_panel"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_51

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildCustomizePanel(Landroid/widget/LinearLayout;)V

    .line 3098
    :cond_51
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyStockLightPaddings(Landroid/app/Dialog;)V

    .line 3099
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncCustomizeUi()V

    .line 3100
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeShowListenerSet:Z

    if-nez v2, :cond_66

    .line 3101
    const/4 v2, 0x1

    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeShowListenerSet:Z

    .line 3102
    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$44;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$44;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 3110
    :cond_66
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->requestLayout()V
    :try_end_69
    .catchall {:try_start_0 .. :try_end_69} :catchall_6b

    .line 3113
    goto :goto_73

    .line 3089
    :cond_6a
    :goto_6a
    return-void

    .line 3111
    :catchall_6b
    move-exception v0

    .line 3112
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "inject customization failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3114
    :goto_73
    return-void
.end method

.method private injectDictionaryRow()V
    .registers 13

    .line 1711
    const-string v0, "tolino_dict_row"

    :try_start_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;

    move-result-object v1

    .line 1712
    if-eqz v1, :cond_162

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_162

    .line 1713
    :cond_10
    const-string v2, "font_settings_viewswitcher"

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1714
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_1f

    return-void

    .line 1715
    :cond_1f
    check-cast v1, Landroid/view/ViewGroup;

    .line 1716
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_29

    return-void

    .line 1717
    :cond_29
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1718
    instance-of v4, v3, Landroid/widget/LinearLayout;

    if-nez v4, :cond_33

    return-void

    .line 1719
    :cond_33
    check-cast v3, Landroid/widget/LinearLayout;

    .line 1720
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_3c

    return-void

    .line 1721
    :cond_3c
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1722
    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1723
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1724
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1725
    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1726
    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {p0, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x41600000    # 14.0f

    invoke-direct {p0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v11

    invoke-virtual {v6, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1727
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1728
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1729
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1730
    nop

    .line 1731
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate()Landroid/widget/TextView;

    move-result-object v8

    .line 1732
    if-eqz v8, :cond_82

    invoke-virtual {v8}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v8

    goto :goto_83

    :cond_82
    const/4 v8, 0x0

    .line 1733
    :goto_83
    if-nez v8, :cond_8b

    const-string v8, "sans-serif"

    invoke-static {v8, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    .line 1734
    :cond_8b
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1735
    const-string v10, "Dictionaries"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1736
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1737
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1738
    invoke-virtual {v9, v2, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1739
    const-string v5, "Open"

    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeOpenStyleButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 1740
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v7, v2, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1741
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1742
    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$25;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$25;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1750
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1751
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1752
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v7, -0x1

    invoke-direct {v5, v7, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1753
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1754
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I

    if-gtz v0, :cond_161

    .line 1755
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    if-lez v0, :cond_ea

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    goto :goto_f4

    :cond_ea
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1756
    :goto_f4
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v4

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v5

    add-int/2addr v4, v5

    .line 1757
    const/4 v5, 0x0

    :goto_fe
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_152

    .line 1758
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 1759
    if-eqz v6, :cond_14f

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v8

    const/16 v9, 0x8

    if-ne v8, v9, :cond_113

    goto :goto_14f

    .line 1760
    :cond_113
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    .line 1762
    if-eqz v8, :cond_120

    iget v9, v8, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v9, :cond_120

    .line 1763
    iget v6, v8, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_142

    .line 1765
    :cond_120
    if-eqz v8, :cond_129

    iget v9, v8, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v9, :cond_129

    iget v9, v8, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_12a

    :cond_129
    move v9, v0

    .line 1766
    :goto_12a
    if-eqz v8, :cond_131

    iget v10, v8, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v10, v7, :cond_131

    move v9, v0

    .line 1767
    :cond_131
    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v9, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 1768
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 1767
    invoke-virtual {v6, v9, v10}, Landroid/view/View;->measure(II)V

    .line 1769
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    .line 1771
    :goto_142
    add-int/2addr v4, v6

    .line 1772
    instance-of v6, v8, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v6, :cond_14f

    .line 1773
    check-cast v8, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1774
    iget v6, v8, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v8, v8, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v6, v8

    add-int/2addr v4, v6

    .line 1757
    :cond_14f
    :goto_14f
    add-int/lit8 v5, v5, 0x1

    goto :goto_fe

    .line 1777
    :cond_152
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1778
    if-lez v4, :cond_161

    if-eqz v0, :cond_161

    .line 1779
    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1780
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1781
    iput v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I
    :try_end_161
    .catchall {:try_start_2 .. :try_end_161} :catchall_163

    .line 1786
    :cond_161
    goto :goto_16b

    .line 1712
    :cond_162
    :goto_162
    return-void

    .line 1784
    :catchall_163
    move-exception v0

    .line 1785
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "inject dictionary row failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1787
    :goto_16b
    return-void
.end method

.method private injectTypographyRows(Landroid/app/Dialog;)V
    .registers 22

    .line 1612
    move-object/from16 v8, p0

    move-object/from16 v0, p1

    const-string v1, "tolino_typo_rows"

    :try_start_6
    const-string v2, "font_settings_viewswitcher"

    invoke-direct {v8, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 1613
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_15

    return-void

    .line 1614
    :cond_15
    check-cast v2, Landroid/view/ViewGroup;

    .line 1615
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_1f

    return-void

    .line 1616
    :cond_1f
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1617
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-nez v3, :cond_29

    return-void

    .line 1618
    :cond_29
    move-object v10, v2

    check-cast v10, Landroid/widget/LinearLayout;

    .line 1619
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_36

    .line 1620
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncTypographyUi()V

    .line 1621
    return-void

    .line 1623
    :cond_36
    const-string v2, "viewer_menu_font_reset_checkbox_layout"

    invoke-direct {v8, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .line 1624
    if-eqz v11, :cond_4d

    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, v10, :cond_4d

    .line 1625
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v2

    goto :goto_51

    :cond_4d
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    .line 1627
    :goto_51
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1628
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1629
    const/16 v12, 0x10

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1630
    const/high16 v13, 0x41f00000    # 30.0f

    invoke-direct {v8, v13}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {v8, v13}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-virtual {v3, v4, v9, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1631
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1632
    const-string v1, "Hyphenation"

    invoke-direct {v8, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v4, v9, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1634
    const-string v1, ""

    invoke-direct {v8, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLangValue:Landroid/widget/TextView;

    .line 1635
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v8, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v8, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    invoke-direct {v8, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {v8, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-virtual {v1, v5, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1636
    iget-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLangValue:Landroid/widget/TextView;

    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1637
    iget-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLangValue:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1638
    iget-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLangValue:Landroid/widget/TextView;

    new-instance v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;

    invoke-direct {v4, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1654
    iget-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLangValue:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1656
    new-instance v1, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {v1, v8}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;)V

    iput-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 1657
    new-instance v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$23;

    invoke-direct {v4, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity$23;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v1, v4}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1665
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42900000    # 72.0f

    invoke-direct {v8, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x42600000    # 56.0f

    invoke-direct {v8, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1666
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v8, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1667
    iget-object v4, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1668
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1670
    const-string v1, "viewer_menu_font_lineheight_m"

    invoke-direct {v8, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1671
    if-eqz v0, :cond_148

    .line 1672
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 1673
    if-nez v0, :cond_10d

    const/4 v0, 0x0

    goto :goto_113

    :cond_10d
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 1674
    :goto_113
    if-eqz v0, :cond_148

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, v10, :cond_148

    .line 1675
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    add-int/2addr v0, v7

    .line 1676
    const-string v4, "Paragraph spacing:"

    sget-object v17, Lde/telekom/epub/ui/activities/NativeReaderActivity;->PARA_STEPS:[I

    iget-object v3, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraOptions:[Landroid/view/View;

    const/16 v18, 0x0

    move-object/from16 v1, p0

    move-object v2, v10

    move-object/from16 v19, v3

    move v3, v0

    move-object/from16 v5, v17

    move-object/from16 v6, v19

    const/16 v16, 0x1

    move/from16 v7, v18

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->addTypographyOptionRow(Landroid/widget/LinearLayout;ILjava/lang/String;[I[Landroid/view/View;Z)Landroid/widget/LinearLayout;

    .line 1678
    add-int/lit8 v3, v0, 0x1

    const-string v4, "First-line indent:"

    sget-object v5, Lde/telekom/epub/ui/activities/NativeReaderActivity;->INDENT_STEPS:[I

    iget-object v6, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->indentOptions:[Landroid/view/View;

    const/4 v7, 0x1

    move-object/from16 v1, p0

    move-object v2, v10

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->addTypographyOptionRow(Landroid/widget/LinearLayout;ILjava/lang/String;[I[Landroid/view/View;Z)Landroid/widget/LinearLayout;

    .line 1683
    :cond_148
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1684
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1685
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1686
    invoke-direct {v8, v13}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-direct {v8, v13}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v9, v2, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1687
    const-string v1, "tolino_typo_row"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1688
    const-string v1, "Embedded style"

    invoke-direct {v8, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1690
    new-instance v1, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {v1, v8}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;)V

    iput-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 1691
    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$24;

    invoke-direct {v2, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity$24;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1699
    iget-object v1, v8, Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42900000    # 72.0f

    invoke-direct {v8, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x42600000    # 56.0f

    invoke-direct {v8, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1700
    if-eqz v11, :cond_1a3

    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, v10, :cond_1a3

    .line 1701
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    goto :goto_1a7

    :cond_1a3
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    .line 1702
    :goto_1a7
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1703
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncTypographyUi()V
    :try_end_1b7
    .catchall {:try_start_6 .. :try_end_1b7} :catchall_1b8

    .line 1706
    goto :goto_1c0

    .line 1704
    :catchall_1b8
    move-exception v0

    .line 1705
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "inject typography rows failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1707
    :goto_1c0
    return-void
.end method

.method private loadCustomizationPrefs()V
    .registers 6

    .line 2904
    :try_start_0
    const-string v0, "native_reader_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2905
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockNightModeEnabled()Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkMode:Z

    .line 2906
    const-string v2, "contrast_index"

    const/16 v3, 0xf

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x38

    invoke-static {v2, v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clampInt(III)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I

    .line 2907
    const-string v2, "refresh_every_pages"

    const/4 v3, 0x6

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x14

    invoke-static {v2, v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clampInt(III)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    .line 2908
    const-string v2, "refresh_enabled"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    .line 2909
    const-string v2, "refresh_on_chapter"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshOnChapter:Z

    .line 2910
    const-string v2, "refresh_black_flash"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshBlackFlash:Z

    .line 2911
    const-string v2, "hyph_on"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphOn:Z

    .line 2912
    const-string v2, "hyph_lang"

    const-string v4, "en-US"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2913
    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_5f

    iput-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;

    .line 2914
    :cond_5f
    sget-object v2, Lde/telekom/epub/ui/activities/NativeReaderActivity;->INDENT_STEPS:[I

    const-string v4, "first_indent"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v2, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->nearestOption([II)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->firstIndentPct:I

    .line 2915
    sget-object v2, Lde/telekom/epub/ui/activities/NativeReaderActivity;->PARA_STEPS:[I

    const-string v4, "para_spacing"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->nearestOption([II)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraSpacingPct:I

    .line 2916
    const-string v1, "embedded_style"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedStyleOn:Z
    :try_end_83
    .catchall {:try_start_0 .. :try_end_83} :catchall_84

    goto :goto_85

    .line 2917
    :catchall_84
    move-exception v0

    :goto_85
    nop

    .line 2918
    return-void
.end method

.method private loadUserFonts()V
    .registers 8

    .line 1790
    invoke-static {p0}, Lde/telekom/epub/ui/activities/UserFonts;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 1791
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    .line 1792
    if-eqz v0, :cond_48

    .line 1793
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_48

    .line 1794
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    .line 1795
    nop

    .line 1796
    const/4 v4, 0x0

    :goto_1d
    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3d

    .line 1797
    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    iget-object v5, v5, Lde/telekom/epub/ui/activities/UserFonts$Entry;->family:Ljava/lang/String;

    iget-object v6, v3, Lde/telekom/epub/ui/activities/UserFonts$Entry;->family:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3a

    .line 1798
    nop

    .line 1799
    const/4 v4, 0x1

    goto :goto_3e

    .line 1796
    :cond_3a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :cond_3d
    const/4 v4, 0x0

    .line 1802
    :goto_3e
    if-nez v4, :cond_45

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogUserFonts:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1793
    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 1805
    :cond_48
    return-void
.end method

.method private makeActionButton(Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 11

    .line 3383
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3384
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3385
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate()Landroid/widget/TextView;

    move-result-object p1

    .line 3386
    const/4 v1, 0x1

    if-eqz p1, :cond_1b

    .line 3387
    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_24

    .line 3389
    :cond_1b
    const-string p1, "serif"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3391
    :goto_24
    const/high16 p1, 0x41d00000    # 26.0f

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 3392
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 3393
    const/high16 p1, 0x41300000    # 11.0f

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, p1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3394
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 3395
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 3396
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3397
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p1

    .line 3398
    const/4 v3, 0x2

    const/high16 v4, -0x1000000

    if-eqz p2, :cond_6f

    .line 3399
    new-instance v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;

    int-to-float p1, p1

    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v5, v1, p1, v6, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;-><init>(ZFFI)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_80

    .line 3401
    :cond_6f
    new-instance v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;

    int-to-float p1, p1

    const/16 v6, 0xe6

    invoke-static {v6, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const/high16 v7, 0x3fc00000    # 1.5f

    invoke-direct {v5, v2, p1, v7, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;-><init>(ZFFI)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3403
    :goto_80
    const/4 p1, -0x1

    if-eqz p2, :cond_85

    const/4 v5, -0x1

    goto :goto_87

    :cond_85
    const/high16 v5, -0x1000000

    .line 3404
    :goto_87
    if-eqz p2, :cond_8a

    goto :goto_8b

    :cond_8a
    const/4 v4, -0x1

    .line 3405
    :goto_8b
    new-instance p1, Landroid/content/res/ColorStateList;

    new-array p2, v3, [[I

    const v3, 0x10100a7

    filled-new-array {v3}, [I

    move-result-object v3

    aput-object v3, p2, v2

    new-array v2, v2, [I

    aput-object v2, p2, v1

    filled-new-array {v4, v5}, [I

    move-result-object v1

    invoke-direct {p1, p2, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 3408
    return-object v0
.end method

.method private makeCloseIcon(Landroid/view/View$OnClickListener;)Landroid/view/View;
    .registers 4

    .line 948
    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$9;

    invoke-direct {v0, p0, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$9;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/content/Context;)V

    .line 961
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 962
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 963
    const-string v1, "Close"

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 964
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 965
    return-object v0
.end method

.method private makeCustomizeSeekBar(I)Landroid/widget/SeekBar;
    .registers 8

    .line 3225
    nop

    .line 3227
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "light_settings_brightness"

    const-string v3, "layout"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 3228
    if-eqz v1, :cond_42

    .line 3229
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 3230
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "light_settings_brightness_seekbar"

    const-string v4, "id"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 3231
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 3232
    instance-of v2, v1, Landroid/widget/SeekBar;

    if-eqz v2, :cond_42

    .line 3233
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 3234
    if-eqz v2, :cond_3f

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 3235
    :cond_3f
    check-cast v1, Landroid/widget/SeekBar;
    :try_end_41
    .catchall {:try_start_2 .. :try_end_41} :catchall_43

    move-object v0, v1

    .line 3240
    :cond_42
    goto :goto_4b

    .line 3238
    :catchall_43
    move-exception v1

    .line 3239
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "seekbar inflate failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3241
    :goto_4b
    if-nez v0, :cond_52

    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 3242
    :cond_52
    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 3243
    return-object v0
.end method

.method private makeDivider(Z)Landroid/view/View;
    .registers 6

    .line 969
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 970
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 971
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eqz p1, :cond_21

    .line 972
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {p1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_31

    .line 974
    :cond_21
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {p1, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    :goto_31
    return-object v0
.end method

.method private makeOpenStyleButton(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 3376
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeActionButton(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    .line 3377
    const/high16 v1, 0x41b80000    # 23.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 3378
    const-string v0, "tolino_action_button"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 3379
    return-object p1
.end method

.method private makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 6

    .line 935
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 936
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 937
    const/high16 p1, -0x1000000

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 938
    const-string p1, "serif"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 939
    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 940
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 941
    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 942
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 943
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 944
    return-object v0
.end method

.method private static nearestOption([II)I
    .registers 6

    .line 1539
    if-eqz p0, :cond_24

    array-length v0, p0

    if-nez v0, :cond_6

    goto :goto_24

    .line 1540
    :cond_6
    const/4 v0, 0x0

    aget v0, p0, v0

    .line 1541
    sub-int v1, p1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 1542
    const/4 v2, 0x1

    :goto_10
    array-length v3, p0

    if-ge v2, v3, :cond_23

    .line 1543
    aget v3, p0, v2

    sub-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 1544
    if-ge v3, v1, :cond_20

    aget v0, p0, v2

    move v1, v3

    .line 1542
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 1546
    :cond_23
    return v0

    .line 1539
    :cond_24
    :goto_24
    return p1
.end method

.method private normalTypeface()Landroid/graphics/Typeface;
    .registers 3

    .line 920
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate()Landroid/widget/TextView;

    move-result-object v0

    .line 921
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 922
    :cond_11
    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method static normalizePath(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 344
    if-eqz p0, :cond_5a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5a

    .line 345
    :cond_9
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, "content://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 347
    :cond_19
    :try_start_19
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 348
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 349
    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_27
    .catchall {:try_start_19 .. :try_end_27} :catchall_2b

    if-nez v1, :cond_2a

    move-object p0, v0

    .line 350
    :cond_2a
    :goto_2a
    goto :goto_2d

    :catchall_2b
    move-exception v0

    goto :goto_2a

    .line 352
    :cond_2d
    :goto_2d
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 353
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 354
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_41

    return-object p0

    .line 356
    :cond_41
    :try_start_41
    invoke-static {p0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 357
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_54
    .catchall {:try_start_41 .. :try_end_54} :catchall_57

    if-eqz v1, :cond_58

    return-object v0

    .line 358
    :catchall_57
    move-exception v0

    :cond_58
    nop

    .line 360
    :cond_59
    return-object p0

    .line 344
    :cond_5a
    :goto_5a
    const/4 p0, 0x0

    return-object p0
.end method

.method private openPopup(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 9

    .line 1300
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    .line 1301
    :cond_6
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dismissPopup()V

    .line 1302
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    .line 1303
    const/high16 v1, -0x67000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1304
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1305
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$16;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$16;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1308
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    .line 1309
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1310
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->panelBackground()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1311
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1312
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$17;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$17;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1315
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1316
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1317
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1318
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1319
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    .line 1320
    if-nez p1, :cond_77

    const-string p1, ""

    :cond_77
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1321
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    const/high16 v3, -0x1000000

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1322
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1323
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {p1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1324
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1325
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1326
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupTitleView:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1327
    new-instance p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$18;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$18;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeCloseIcon(Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    .line 1330
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1331
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1332
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1333
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1334
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    .line 1335
    if-gtz p1, :cond_eb

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1336
    :cond_eb
    const/high16 v0, 0x438c0000    # 280.0f

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/high16 v0, 0x44020000    # 520.0f

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1337
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x11

    invoke-direct {v2, p1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1338
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1339
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    return-object p1
.end method

.method private static pagesTitleText(I)Ljava/lang/String;
    .registers 3

    .line 3261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Full page refresh / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesValueText(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pagesValueText(I)Ljava/lang/String;
    .registers 2

    .line 3256
    if-gtz p0, :cond_5

    const-string p0, "Off"

    return-object p0

    .line 3257
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const-string p0, "1 page"

    goto :goto_1e

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " pages"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1e
    return-object p0
.end method

.method private panelBackground()Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 926
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 927
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 928
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 929
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 930
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 931
    return-object v0
.end method

.method private parseToc(Ljava/lang/String;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    .line 642
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 643
    if-eqz p1, :cond_6f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_6f

    .line 644
    :cond_e
    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 645
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v1, :cond_6e

    aget-object v4, p1, v3

    .line 646
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_22

    goto :goto_6b

    .line 647
    :cond_22
    const-string v5, "\t"

    const/4 v6, 0x3

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 648
    array-length v5, v4

    if-ge v5, v6, :cond_2d

    goto :goto_6b

    .line 649
    :cond_2d
    nop

    .line 650
    nop

    .line 651
    :try_start_2f
    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_3a

    goto :goto_3c

    :catchall_3a
    move-exception v5

    const/4 v5, 0x0

    .line 652
    :goto_3c
    const/4 v6, 0x1

    :try_start_3d
    aget-object v6, v4, v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_49

    move v8, v6

    goto :goto_4b

    :catchall_49
    move-exception v6

    const/4 v8, 0x0

    .line 653
    :goto_4b
    const/4 v6, 0x2

    aget-object v9, v4, v6

    .line 654
    new-instance v4, Lde/telekom/epub/business/beans/BeanTocEntry;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "native:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    int-to-double v11, v5

    move-object v7, v4

    invoke-direct/range {v7 .. v12}, Lde/telekom/epub/business/beans/BeanTocEntry;-><init>(ILjava/lang/String;Ljava/lang/String;D)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 645
    :goto_6b
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 656
    :cond_6e
    return-object v0

    .line 643
    :cond_6f
    :goto_6f
    return-object v0
.end method

.method private static pointNearBox(IILde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;)Z
    .registers 4

    .line 1077
    iget v0, p2, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->x0:I

    add-int/lit8 v0, v0, -0xa

    if-lt p0, v0, :cond_1a

    iget v0, p2, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->x1:I

    add-int/lit8 v0, v0, 0xa

    if-gt p0, v0, :cond_1a

    iget p0, p2, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->y0:I

    add-int/lit8 p0, p0, -0x6

    if-lt p1, p0, :cond_1a

    iget p0, p2, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->y1:I

    add-int/lit8 p0, p0, 0x8

    if-gt p1, p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method private positionSelectionBar(Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;)V"
        }
    .end annotation

    .line 980
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_e2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-eqz v0, :cond_e2

    if-eqz p1, :cond_e2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_e2

    .line 981
    :cond_12
    nop

    .line 982
    nop

    .line 983
    const v0, 0x7fffffff

    const/4 v1, 0x0

    const/high16 v2, -0x80000000

    const v3, 0x7fffffff

    const/4 v4, 0x0

    const/high16 v5, -0x80000000

    const/high16 v6, -0x80000000

    :goto_22
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-ge v4, v7, :cond_4c

    .line 984
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [I

    .line 985
    aget v9, v7, v1

    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 986
    aget v8, v7, v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 987
    const/4 v8, 0x1

    aget v8, v7, v8

    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 988
    const/4 v8, 0x3

    aget v7, v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 983
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 990
    :cond_4c
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/NativeReaderView;->getWidth()I

    move-result p1

    .line 991
    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/NativeReaderView;->getHeight()I

    move-result v4

    .line 992
    if-lez p1, :cond_e1

    if-gtz v4, :cond_5e

    goto/16 :goto_e1

    .line 993
    :cond_5e
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    int-to-float v0, v0

    invoke-virtual {v7, v0}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewX(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 994
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    int-to-float v5, v5

    invoke-virtual {v7, v5}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewX(F)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 995
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    int-to-float v3, v3

    invoke-virtual {v7, v3}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewY(F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 996
    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    int-to-float v6, v6

    invoke-virtual {v7, v6}, Lde/telekom/epub/ui/activities/NativeReaderView;->pageToViewY(F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 997
    const/high16 v7, 0x42500000    # 52.0f

    invoke-direct {p0, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    .line 998
    iget-object v9, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 999
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 1000
    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v7, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 999
    invoke-virtual {v1, v2, v9}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1001
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    .line 1002
    add-int/2addr v0, v5

    div-int/2addr v0, v8

    div-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v2

    .line 1003
    sub-int/2addr p1, v1

    const/4 v2, 0x4

    sub-int/2addr p1, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1004
    sub-int/2addr v3, v7

    add-int/lit8 v3, v3, -0xa

    .line 1005
    if-ge v3, v2, :cond_c1

    add-int/lit8 v3, v6, 0xc

    .line 1006
    :cond_c1
    sub-int/2addr v4, v7

    sub-int/2addr v4, v2

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1007
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x33

    invoke-direct {v2, v1, v7, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1008
    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1009
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1010
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1011
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 1012
    return-void

    .line 992
    :cond_e1
    :goto_e1
    return-void

    .line 980
    :cond_e2
    :goto_e2
    return-void
.end method

.method private postError(Ljava/lang/String;I)V
    .registers 5

    .line 731
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 739
    return-void
.end method

.method private postOpened(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    .registers 5

    .line 660
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$4;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 692
    return-void
.end method

.method private postRender(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    .registers 5

    .line 2643
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$39;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2658
    return-void
.end method

.method private postSettings(Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;I)V
    .registers 5

    .line 2869
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$41;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2890
    return-void
.end method

.method private static preferencesManager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2937
    const-string v0, "de.telekom.epub.application.ApplicationPreferencesManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2938
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private readStyle()Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;
    .registers 3

    .line 399
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 400
    if-nez v0, :cond_c

    .line 401
    :try_start_4
    invoke-static {}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getDefaultSettings()Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    goto :goto_a

    :catchall_9
    move-exception v1

    .line 402
    :goto_a
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 404
    :cond_c
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->computeStyle(Landroid/content/Context;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v0

    return-object v0
.end method

.method private static refreshModeValue(Ljava/lang/String;I)I
    .registers 4

    .line 3076
    :try_start_0
    const-string v0, "de.telekom.epub.utils.ScreenHelper$RefreshMode"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 3077
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 3078
    const-string v1, "intValue"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 3079
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 3080
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return p0

    .line 3081
    :catchall_19
    move-exception p0

    .line 3082
    return p1
.end method

.method private refreshTranslateButtons(Ljava/lang/String;)V
    .registers 5

    .line 1239
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangEn:Landroid/widget/TextView;

    const-string v1, "serif"

    if-eqz v0, :cond_13

    .line 1240
    const-string v2, "en"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1242
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLangDe:Landroid/widget/TextView;

    if-eqz v0, :cond_24

    .line 1243
    const-string v2, "de"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1245
    :cond_24
    return-void
.end method

.method private refreshUserFonts()V
    .registers 4

    .line 1819
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogStockNames:[Ljava/lang/String;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogGrid:Landroid/widget/LinearLayout;

    if-nez v0, :cond_9

    goto :goto_26

    .line 1820
    :cond_9
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadUserFonts()V

    .line 1821
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogStockNames:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->combinedFontNames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;

    .line 1822
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    .line 1823
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogClickListener:Landroid/view/View$OnClickListener;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildFontSelectPage(Landroid/view/View$OnClickListener;)V

    .line 1824
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;

    move-result-object v0

    .line 1825
    if-eqz v0, :cond_25

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyUserFontLabel(Landroid/app/Dialog;)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_27

    .line 1828
    :cond_25
    goto :goto_2f

    .line 1819
    :cond_26
    :goto_26
    return-void

    .line 1826
    :catchall_27
    move-exception v0

    .line 1827
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "refresh user fonts failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1829
    :goto_2f
    return-void
.end method

.method private requestEinkFullRefresh()V
    .registers 2

    .line 3056
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshBlackFlash:Z

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestEinkFullRefresh(Z)V

    .line 3057
    return-void
.end method

.method private requestEinkFullRefresh(Z)V
    .registers 12

    .line 3060
    const-string v0, "TOLINO_NATIVE"

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-nez v1, :cond_7

    return-void

    .line 3061
    :cond_7
    if-eqz p1, :cond_c

    const-string v1, "FULL_REFRESH"

    goto :goto_e

    :cond_c
    const-string v1, "GLR16_FULL"

    .line 3062
    :goto_e
    if-eqz p1, :cond_13

    const/16 p1, 0x22

    goto :goto_15

    :cond_13
    const/16 p1, 0x27

    .line 3064
    :goto_15
    :try_start_15
    invoke-static {v1, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshModeValue(Ljava/lang/String;I)I

    move-result p1

    .line 3065
    const-string v2, "de.telekom.epub.utils.ScreenHelper"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 3066
    const-string v3, "refreshPartial"

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/view/View;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v6, v5, v9

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 3067
    new-array v3, v4, [Ljava/lang/Object;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    aput-object v4, v3, v7

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v8

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v9

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 3068
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "eink refresh mode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_71
    .catchall {:try_start_15 .. :try_end_71} :catchall_72

    .line 3071
    goto :goto_89

    .line 3069
    :catchall_72
    move-exception p1

    .line 3070
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eink refresh failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3072
    :goto_89
    return-void
.end method

.method private requestTranslation(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1256
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    invoke-direct {v1, p0, p2, p3, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1277
    return-void
.end method

.method private rerenderCurrentPage()V
    .registers 9

    .line 3004
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    if-eqz v0, :cond_2d

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z

    if-nez v0, :cond_2d

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    if-gtz v0, :cond_11

    goto :goto_2d

    .line 3005
    :cond_11
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 3006
    iget v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    .line 3007
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    add-int/lit8 v6, v0, 0x1

    iput v6, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    .line 3008
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 3009
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity$43;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;IJI)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3034
    return-void

    .line 3004
    :cond_2d
    :goto_2d
    return-void
.end method

.method private resetFontSelectPage(Landroid/app/Dialog;)V
    .registers 4

    .line 2230
    :try_start_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    if-nez p1, :cond_5

    return-void

    .line 2231
    :cond_5
    instance-of v0, p1, Landroid/widget/ViewSwitcher;

    if-eqz v0, :cond_14

    .line 2232
    check-cast p1, Landroid/widget/ViewSwitcher;

    .line 2233
    invoke-virtual {p1}, Landroid/widget/ViewSwitcher;->getDisplayedChild()I

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Landroid/widget/ViewSwitcher;->showPrevious()V

    .line 2235
    :cond_14
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 2236
    if-eqz p1, :cond_34

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I

    if-lez v0, :cond_34

    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPage1Height:I

    if-eq v0, v1, :cond_34

    .line 2237
    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 2238
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2239
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->requestLayout()V
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_33

    goto :goto_34

    .line 2242
    :catchall_33
    move-exception p1

    :cond_34
    :goto_34
    nop

    .line 2243
    return-void
.end method

.method private resizeFontDialogTexts(Landroid/view/View;)V
    .registers 6

    .line 1463
    if-nez p1, :cond_3

    return-void

    .line 1464
    :cond_3
    instance-of v0, p1, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_5e

    .line 1465
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1466
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    .line 1467
    const-string v3, "FontIcon"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_53

    const-string v3, "RadioButton"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_53

    const-string v3, "SwitchButton"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_53

    .line 1468
    const-string v3, "CheckBox"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 1469
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const-string v3, "tolino_action_button"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 1470
    const-string v0, "font_settings_button_font_size_category_1_text"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    if-eq v2, v0, :cond_53

    .line 1471
    const-string v0, "font_settings_button_font_size_category_9_text"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    if-ne v2, v0, :cond_51

    goto :goto_53

    :cond_51
    const/4 v0, 0x0

    goto :goto_54

    :cond_53
    :goto_53
    const/4 v0, 0x1

    .line 1472
    :goto_54
    if-nez v0, :cond_5e

    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1474
    :cond_5e
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_75

    .line 1475
    check-cast p1, Landroid/view/ViewGroup;

    .line 1476
    nop

    :goto_65
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_75

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->resizeFontDialogTexts(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_65

    .line 1478
    :cond_75
    return-void
.end method

.method private resolveBookPath()Ljava/lang/String;
    .registers 4

    .line 328
    nop

    .line 330
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 331
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_d

    goto :goto_c

    :cond_b
    move-object v1, v0

    .line 332
    :goto_c
    goto :goto_f

    :catchall_d
    move-exception v1

    move-object v1, v0

    .line 333
    :goto_f
    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_19

    :cond_17
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->filePath:Ljava/lang/String;

    .line 334
    :cond_19
    if-eqz v1, :cond_21

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 336
    :cond_21
    :try_start_21
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_28

    :goto_27
    goto :goto_31

    :cond_28
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    goto :goto_27

    .line 337
    :goto_31
    if-eqz v0, :cond_38

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0
    :try_end_37
    .catchall {:try_start_21 .. :try_end_37} :catchall_39

    move-object v1, v0

    .line 338
    :cond_38
    :goto_38
    goto :goto_3b

    :catchall_39
    move-exception v0

    goto :goto_38

    .line 340
    :cond_3b
    :goto_3b
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private restorePage(I)I
    .registers 8

    .line 505
    const-string v0, ":page"

    .line 507
    const/4 v1, 0x0

    const/4 v2, -0x1

    :try_start_4
    const-string v3, "native_reader_progress"

    invoke-virtual {p0, v3, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 508
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3d

    .line 509
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_3a
    .catchall {:try_start_4 .. :try_end_3a} :catchall_3c

    move v2, v0

    goto :goto_3d

    .line 511
    :catchall_3c
    move-exception v0

    :cond_3d
    :goto_3d
    nop

    .line 512
    if-gez v2, :cond_54

    .line 514
    :try_start_40
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 515
    if-eqz v0, :cond_51

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v3

    if-lez v3, :cond_51

    .line 516
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0
    :try_end_4e
    .catchall {:try_start_40 .. :try_end_4e} :catchall_52

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    .line 518
    :cond_51
    :goto_51
    goto :goto_54

    :catchall_52
    move-exception v0

    goto :goto_51

    .line 520
    :cond_54
    :goto_54
    if-gez v2, :cond_57

    goto :goto_58

    :cond_57
    move v1, v2

    .line 521
    :goto_58
    if-lt v1, p1, :cond_5c

    add-int/lit8 v1, p1, -0x1

    .line 522
    :cond_5c
    return v1
.end method

.method private saveCustomizationBoolean(Ljava/lang/String;Z)V
    .registers 5

    .line 2932
    :try_start_0
    const-string v0, "native_reader_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    goto :goto_14

    .line 2933
    :catchall_13
    move-exception p1

    :goto_14
    nop

    .line 2934
    return-void
.end method

.method private saveCustomizationInt(Ljava/lang/String;I)V
    .registers 5

    .line 2926
    :try_start_0
    const-string v0, "native_reader_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    goto :goto_14

    .line 2927
    :catchall_13
    move-exception p1

    :goto_14
    nop

    .line 2928
    return-void
.end method

.method private saveLastStyle(Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
    .registers 5

    .line 526
    if-eqz p1, :cond_71

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_71

    .line 528
    :cond_7
    :try_start_7
    const-string v0, "native_reader_progress"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 529
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_path"

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    .line 530
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_w"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    .line 531
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_h"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    .line 532
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_face"

    iget-object v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    .line 533
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_size"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    .line 534
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_line"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    .line 535
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_left"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    .line 536
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_top"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    .line 537
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_right"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    .line 538
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_bottom"

    iget v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    .line 539
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_align"

    iget-object p1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    .line 540
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 541
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_6d
    .catchall {:try_start_7 .. :try_end_6d} :catchall_6e

    goto :goto_6f

    .line 542
    :catchall_6e
    move-exception p1

    :goto_6f
    nop

    .line 543
    return-void

    .line 526
    :cond_71
    :goto_71
    return-void
.end method

.method private saveProgress()V
    .registers 4

    .line 546
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z

    if-eqz v0, :cond_55

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    if-eqz v0, :cond_55

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    if-gtz v0, :cond_d

    goto :goto_55

    .line 548
    :cond_d
    :try_start_d
    const-string v0, "native_reader_progress"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 549
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":page"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":count"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_51
    .catchall {:try_start_d .. :try_end_51} :catchall_52

    goto :goto_53

    .line 550
    :catchall_52
    move-exception v0

    :goto_53
    nop

    .line 551
    return-void

    .line 546
    :cond_55
    :goto_55
    return-void
.end method

.method private scheduleLongPress(FF)V
    .registers 6

    .line 1038
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->cancelLongPress()V

    .line 1039
    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;FF)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressRunnable:Ljava/lang/Runnable;

    .line 1066
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x1c2

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1067
    return-void
.end method

.method private setContrastIndex(I)V
    .registers 4

    .line 2976
    const/4 v0, 0x0

    const/16 v1, 0x38

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clampInt(III)I

    move-result p1

    .line 2977
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I

    if-ne p1, v0, :cond_c

    return-void

    .line 2978
    :cond_c
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I

    .line 2979
    const-string v0, "contrast_index"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationInt(Ljava/lang/String;I)V

    .line 2980
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "contrast index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2981
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->rerenderCurrentPage()V

    .line 2982
    return-void
.end method

.method private setDarkModeEnabled(Z)V
    .registers 4

    .line 2968
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkMode:Z

    .line 2969
    const-string v0, "dark_mode"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationBoolean(Ljava/lang/String;Z)V

    .line 2970
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applySystemNightMode(Z)V

    .line 2971
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dark mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2972
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->rerenderCurrentPage()V

    .line 2973
    return-void
.end method

.method private setPopupBody(Ljava/lang/String;)V
    .registers 6

    .line 1360
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    if-eqz v0, :cond_90

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_90

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupScroll:Landroid/widget/ScrollView;

    if-nez v1, :cond_e

    goto/16 :goto_90

    .line 1361
    :cond_e
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1362
    const/high16 p1, 0x43f00000    # 480.0f

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p1

    .line 1363
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v0, :cond_31

    .line 1364
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1366
    :cond_31
    const/high16 v0, 0x42f00000    # 120.0f

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    sub-int/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1367
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    const/high16 v2, -0x80000000

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 1368
    const/4 v2, 0x0

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 1367
    invoke-virtual {v1, p1, v3}, Landroid/widget/TextView;->measure(II)V

    .line 1369
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-nez p1, :cond_57

    goto :goto_5b

    :cond_57
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 1370
    :goto_5b
    if-gtz v2, :cond_67

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget v2, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1371
    :cond_67
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result p1

    const/high16 v0, 0x43480000    # 200.0f

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v0

    sub-int/2addr v2, v0

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1372
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1373
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1374
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 1375
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1376
    return-void

    .line 1360
    :cond_90
    :goto_90
    return-void
.end method

.method private setRefreshBlackFlash(Z)V
    .registers 4

    .line 2998
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshBlackFlash:Z

    .line 2999
    const-string v0, "refresh_black_flash"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationBoolean(Ljava/lang/String;Z)V

    .line 3000
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "black flash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3001
    return-void
.end method

.method private setRefreshEnabled(Z)V
    .registers 4

    .line 2985
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    .line 2986
    const-string v0, "refresh_enabled"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationBoolean(Ljava/lang/String;Z)V

    .line 2987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "full refresh enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2988
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncCustomizeUi()V

    .line 2989
    return-void
.end method

.method private setRefreshOnChapter(Z)V
    .registers 4

    .line 2992
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshOnChapter:Z

    .line 2993
    const-string v0, "refresh_on_chapter"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationBoolean(Ljava/lang/String;Z)V

    .line 2994
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refresh on chapter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2995
    return-void
.end method

.method private setTranslateTarget(Ljava/lang/String;)V
    .registers 4

    .line 1293
    :try_start_0
    const-string v0, "native_reader_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "translate_lang"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    goto :goto_16

    .line 1294
    :catchall_15
    move-exception p1

    :goto_16
    nop

    .line 1295
    return-void
.end method

.method private setupFontSelectPage(Landroid/app/Dialog;)V
    .registers 18

    .line 1833
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "tolino_font_select_page"

    :try_start_6
    const-string v0, "font_settings_viewswitcher"

    invoke-direct {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1834
    instance-of v4, v0, Landroid/view/ViewGroup;

    if-nez v4, :cond_15

    return-void

    .line 1835
    :cond_15
    move-object v4, v0

    check-cast v4, Landroid/view/ViewGroup;

    .line 1836
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v5, 0x2

    if-ge v0, v5, :cond_20

    return-void

    .line 1837
    :cond_20
    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1838
    instance-of v7, v0, Landroid/widget/LinearLayout;

    if-nez v7, :cond_2a

    return-void

    .line 1839
    :cond_2a
    move-object v7, v0

    check-cast v7, Landroid/widget/LinearLayout;

    .line 1841
    const-string v0, "font_settings_font_more_area"

    invoke-direct {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 1842
    new-instance v9, Lde/telekom/epub/ui/activities/NativeReaderActivity$26;

    invoke-direct {v9, v1, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity$26;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/ViewGroup;)V

    .line 1855
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/4 v10, -0x1

    if-eqz v0, :cond_5b

    .line 1856
    if-eqz v8, :cond_48

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1857
    :cond_48
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1858
    if-eqz v0, :cond_57

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v2, v10, :cond_57

    .line 1859
    iput v10, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1860
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1862
    :cond_57
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshUserFonts()V
    :try_end_5a
    .catchall {:try_start_6 .. :try_end_5a} :catchall_297

    .line 1863
    return-void

    .line 1866
    :cond_5b
    nop

    .line 1868
    :try_start_5c
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v12, "displayNames"

    invoke-virtual {v0, v12}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1869
    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1870
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_6f
    .catchall {:try_start_5c .. :try_end_6f} :catchall_70

    .line 1871
    goto :goto_72

    :catchall_70
    move-exception v0

    const/4 v0, 0x0

    .line 1872
    :goto_72
    if-eqz v0, :cond_296

    :try_start_74
    array-length v12, v0

    if-nez v12, :cond_79

    goto/16 :goto_296

    .line 1873
    :cond_79
    iput-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogStockNames:[Ljava/lang/String;

    .line 1874
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadUserFonts()V

    .line 1875
    invoke-direct {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->combinedFontNames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12
    :try_end_82
    .catchall {:try_start_74 .. :try_end_82} :catchall_297

    .line 1877
    nop

    .line 1879
    :try_start_83
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v13, "fontFaceOnClickListener"

    invoke-virtual {v0, v13}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1880
    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1881
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_94
    .catchall {:try_start_83 .. :try_end_94} :catchall_95

    .line 1882
    goto :goto_97

    :catchall_95
    move-exception v0

    const/4 v0, 0x0

    .line 1883
    :goto_97
    :try_start_97
    instance-of v13, v0, Landroid/view/View$OnClickListener;

    if-eqz v13, :cond_9f

    .line 1884
    check-cast v0, Landroid/view/View$OnClickListener;

    move-object v13, v0

    goto :goto_a0

    :cond_9f
    const/4 v13, 0x0

    .line 1885
    :goto_a0
    iput-object v13, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogClickListener:Landroid/view/View$OnClickListener;
    :try_end_a2
    .catchall {:try_start_97 .. :try_end_a2} :catchall_297

    .line 1886
    nop

    .line 1888
    :try_start_a3
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v14, "moreFontFaceButtons"

    invoke-virtual {v0, v14}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1889
    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1890
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_b6
    .catchall {:try_start_a3 .. :try_end_b6} :catchall_b7

    .line 1891
    goto :goto_b9

    :catchall_b7
    move-exception v0

    const/4 v0, 0x0

    .line 1893
    :goto_b9
    :try_start_b9
    iput-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogSwitcher:Landroid/view/ViewGroup;

    .line 1894
    iput-object v7, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPage2:Landroid/view/View;

    .line 1895
    iput-object v12, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;

    .line 1896
    iput-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogMoreButtons:Ljava/util/List;

    .line 1897
    const/4 v0, 0x0

    iput v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I

    .line 1899
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 1900
    if-eqz v2, :cond_cf

    .line 1901
    iput v10, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1902
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1904
    :cond_cf
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1905
    const/4 v2, 0x0

    :goto_d3
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_e5

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/16 v14, 0x8

    invoke-virtual {v3, v14}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d3

    .line 1907
    :cond_e5
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1908
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1909
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1910
    const/high16 v14, 0x41f00000    # 30.0f

    invoke-direct {v1, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v15

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    invoke-virtual {v2, v15, v11, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1911
    const-string v5, "tolino_font_select_back"

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1912
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1913
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1914
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1915
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const-string v11, "ic_font_back"

    const-string v15, "drawable"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v11, v15, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 1916
    if-eqz v6, :cond_12e

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1917
    :cond_12e
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41d00000    # 26.0f

    invoke-direct {v1, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    invoke-direct {v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1918
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1919
    const-string v6, "Back"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1920
    const/high16 v6, -0x1000000

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1921
    nop

    .line 1922
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate()Landroid/widget/TextView;

    move-result-object v10

    .line 1923
    if-eqz v10, :cond_15b

    invoke-virtual {v10}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v10

    goto :goto_15c

    :cond_15b
    const/4 v10, 0x0

    .line 1924
    :goto_15c
    if-nez v10, :cond_164

    const-string v10, "sans-serif"

    invoke-static {v10, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    .line 1925
    :cond_164
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1926
    invoke-virtual {v5, v0, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1927
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v10, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1929
    invoke-direct {v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1930
    invoke-virtual {v2, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1931
    new-instance v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$27;

    invoke-direct {v5, v1, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity$27;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/ViewGroup;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1943
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1946
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1947
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogGrid:Landroid/widget/LinearLayout;

    .line 1948
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1949
    iget-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogGrid:Landroid/widget/LinearLayout;

    invoke-direct {v1, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v1, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v15

    invoke-direct {v1, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {v4, v5, v15, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1950
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogGrid:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1952
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1955
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "dialog_font_settings_page_two_ng"

    const-string v4, "layout"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 1956
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogButtons:Ljava/util/ArrayList;

    .line 1957
    if-eqz v2, :cond_1f2

    .line 1958
    const/4 v3, 0x0

    :goto_1de
    const/4 v4, 0x2

    if-ge v3, v4, :cond_1f2

    .line 1959
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v2, v6, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v5

    .line 1960
    iget-object v15, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogButtons:Ljava/util/ArrayList;

    invoke-direct {v1, v5, v15}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->collectFontButtons(Landroid/view/View;Ljava/util/List;)V

    .line 1958
    add-int/lit8 v3, v3, 0x1

    goto :goto_1de

    .line 1964
    :cond_1f2
    array-length v2, v12

    add-int/lit8 v2, v2, 0x14

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x14

    .line 1965
    if-le v2, v3, :cond_28d

    .line 1966
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1967
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1968
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1969
    invoke-direct {v1, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {v1, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {v1, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {v1, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1970
    const-string v3, "<"

    new-instance v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;

    invoke-direct {v4, v1, v13}, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V

    invoke-direct {v1, v3, v14, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    .line 1979
    const-string v4, ">"

    new-instance v5, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;

    invoke-direct {v5, v1, v13}, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V

    invoke-direct {v1, v4, v14, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    .line 1989
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPageLabel:Landroid/widget/TextView;

    .line 1990
    const/high16 v6, -0x1000000

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1991
    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPageLabel:Landroid/widget/TextView;

    const-string v6, "serif"

    invoke-static {v6, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1992
    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPageLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v0, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1993
    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPageLabel:Landroid/widget/TextView;

    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1994
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42480000    # 50.0f

    invoke-direct {v1, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    const/high16 v12, 0x42300000    # 44.0f

    invoke-direct {v1, v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v14

    invoke-direct {v5, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1995
    iget-object v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogPageLabel:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v0, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1996
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {v1, v12}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1997
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2001
    :cond_28d
    if-eqz v8, :cond_292

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2002
    :cond_292
    invoke-direct {v1, v13}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildFontSelectPage(Landroid/view/View$OnClickListener;)V
    :try_end_295
    .catchall {:try_start_b9 .. :try_end_295} :catchall_297

    .line 2005
    goto :goto_29f

    .line 1872
    :cond_296
    :goto_296
    return-void

    .line 2003
    :catchall_297
    move-exception v0

    .line 2004
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "setup font select page failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2006
    :goto_29f
    return-void
.end method

.method private showDictionariesPopup()V
    .registers 17

    .line 2296
    move-object/from16 v0, p0

    iget-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-nez v1, :cond_7

    return-void

    .line 2297
    :cond_7
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 2298
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 2299
    const-string v2, "Dictionaries"

    invoke-direct {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->openPopup(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    if-nez v2, :cond_17

    return-void

    .line 2300
    :cond_17
    iget v2, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I

    .line 2301
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2302
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2303
    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v3, v9, v6, v9, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2304
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v6

    const/16 v8, 0x10

    const/high16 v10, 0x41b00000    # 22.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, -0x1000000

    const/4 v13, -0x1

    const/4 v14, -0x2

    const/high16 v15, 0x41a00000    # 20.0f

    if-eqz v6, :cond_96

    .line 2305
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2306
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No dictionaries found.\n\nCopy StarDict files (.ifo, .idx and .dict or .dict.dz) to:\n"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2307
    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->dictDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2306
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2308
    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2309
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2310
    invoke-virtual {v1, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2311
    invoke-virtual {v1, v5, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2312
    invoke-direct {v0, v15}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {v0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v15}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v6, v10, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2313
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2314
    goto/16 :goto_1ab

    .line 2315
    :cond_96
    const/4 v5, 0x0

    :goto_97
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_1ab

    .line 2316
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    .line 2317
    nop

    .line 2318
    if-lez v5, :cond_ad

    invoke-direct {v0, v9}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2319
    :cond_ad
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2320
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2321
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2322
    invoke-direct {v0, v15}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v15}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v15

    invoke-virtual {v13, v8, v11, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2323
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2324
    iget-object v11, v6, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->bookName:Ljava/lang/String;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2325
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2326
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2327
    invoke-virtual {v8, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2328
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2329
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2330
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v11, v9, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2331
    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v11, 0x40c00000    # 6.0f

    if-lez v5, :cond_125

    .line 2332
    new-instance v14, Lde/telekom/epub/ui/activities/NativeReaderActivity$32;

    invoke-direct {v14, v0, v6, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$32;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryStore$Info;I)V

    const-string v15, "Up"

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {v0, v15, v10, v14}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v14

    .line 2338
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2339
    invoke-direct {v0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    invoke-virtual {v14, v10, v15, v12, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2340
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2342
    :cond_125
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v4

    if-ge v5, v7, :cond_156

    .line 2343
    new-instance v7, Lde/telekom/epub/ui/activities/NativeReaderActivity$33;

    invoke-direct {v7, v0, v6, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$33;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryStore$Info;I)V

    const-string v10, "Down"

    const/high16 v12, 0x41a00000    # 20.0f

    invoke-direct {v0, v10, v12, v7}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    .line 2349
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2350
    invoke-direct {v0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v14

    invoke-virtual {v7, v10, v12, v8, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2351
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2353
    :cond_156
    iget-boolean v7, v6, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->enabled:Z

    if-eqz v7, :cond_15d

    const-string v7, "On"

    goto :goto_15f

    :cond_15d
    const-string v7, "Off"

    :goto_15f
    new-instance v8, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;

    invoke-direct {v8, v0, v6, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryStore$Info;I)V

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {v0, v7, v10, v8}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeTextButton(Ljava/lang/String;FLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    .line 2359
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v8

    iget-boolean v6, v6, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->enabled:Z

    invoke-static {v8, v6}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2360
    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v11}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v11

    invoke-virtual {v7, v8, v10, v6, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2361
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2362
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2315
    add-int/lit8 v5, v5, 0x1

    const/high16 v7, 0x41000000    # 8.0f

    const/16 v8, 0x10

    const/high16 v10, 0x41b00000    # 22.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, -0x1000000

    const/4 v13, -0x1

    const/4 v14, -0x2

    const/high16 v15, 0x41a00000    # 20.0f

    goto/16 :goto_97

    .line 2365
    :cond_1ab
    :goto_1ab
    invoke-direct {v0, v9}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2366
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2367
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2368
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2369
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v6

    invoke-virtual {v1, v5, v7, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2370
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2371
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2372
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2373
    const-string v5, "Download dictionaries"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2374
    const/high16 v5, -0x1000000

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2375
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2376
    const/high16 v5, 0x41f00000    # 30.0f

    invoke-virtual {v2, v9, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2377
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2378
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2379
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v9, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2380
    const-string v2, "Open"

    invoke-direct {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeOpenStyleButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 2381
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2382
    new-instance v4, Lde/telekom/epub/ui/activities/NativeReaderActivity$35;

    invoke-direct {v4, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$35;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 2385
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2386
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2387
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2388
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2389
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2391
    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2393
    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_25a

    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v2, :cond_25a

    .line 2394
    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_275

    .line 2395
    :cond_25a
    const/high16 v2, 0x43f00000    # 480.0f

    invoke-direct {v0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {v0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 2396
    :goto_275
    const/high16 v4, -0x80000000

    invoke-static {v2, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 2397
    invoke-static {v9, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 2396
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->measure(II)V

    .line 2398
    iget-object v2, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 2399
    if-gtz v2, :cond_294

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 2400
    :cond_294
    const/high16 v4, 0x42f00000    # 120.0f

    invoke-direct {v0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x433e0000    # 190.0f

    invoke-direct {v0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v5

    sub-int/2addr v2, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 2401
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 2402
    invoke-virtual {v1}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 2403
    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 2404
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2405
    return-void
.end method

.method private showDownloadDictionariesPopup()V
    .registers 15

    .line 2408
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-nez v0, :cond_5

    return-void

    .line 2409
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 2410
    const-string v0, "Download dictionaries"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->openPopup(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_11

    return-void

    .line 2411
    :cond_11
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2412
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2413
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v2, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2414
    const/4 v2, 0x0

    :goto_2b
    sget-object v4, Lde/telekom/epub/ui/activities/DictionaryDownloader;->ITEMS:[Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    array-length v4, v4

    const/4 v6, -0x1

    const/4 v7, -0x2

    if-ge v2, v4, :cond_ea

    .line 2415
    sget-object v4, Lde/telekom/epub/ui/activities/DictionaryDownloader;->ITEMS:[Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    aget-object v4, v4, v2

    .line 2416
    if-lez v2, :cond_3f

    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeDivider(Z)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2417
    :cond_3f
    invoke-static {v4}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->isInstalled(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)Z

    move-result v8

    .line 2418
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2419
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2420
    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2421
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {p0, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v11

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v12

    invoke-direct {p0, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v10

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v13

    invoke-virtual {v9, v11, v12, v10, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2422
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2423
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2424
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2425
    iget-object v12, v4, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->name:Ljava/lang/String;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2426
    const/high16 v12, -0x1000000

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2427
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2428
    const/high16 v13, 0x41b00000    # 22.0f

    invoke-virtual {v11, v5, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2429
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2430
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2431
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2432
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2433
    iget-object v13, v4, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->detail:Ljava/lang/String;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2434
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2435
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalTypeface()Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2436
    const/high16 v12, 0x41900000    # 18.0f

    invoke-virtual {v11, v5, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2437
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2438
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v5, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2439
    if-eqz v8, :cond_be

    const-string v10, "Installed"

    goto :goto_c0

    :cond_be
    const-string v10, "Download"

    :goto_c0
    invoke-direct {p0, v10}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->makeOpenStyleButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    .line 2440
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2441
    if-nez v8, :cond_db

    .line 2442
    new-instance v8, Lde/telekom/epub/ui/activities/NativeReaderActivity$36;

    invoke-direct {v8, p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity$36;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V

    .line 2445
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2446
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2447
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2448
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2449
    goto :goto_de

    .line 2450
    :cond_db
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2452
    :goto_de
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2414
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2b

    .line 2454
    :cond_ea
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2455
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2457
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2459
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_11c

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v2, :cond_11c

    .line 2460
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_137

    .line 2461
    :cond_11c
    const/high16 v2, 0x43f00000    # 480.0f

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 2462
    :goto_137
    const/high16 v3, -0x80000000

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 2463
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 2462
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->measure(II)V

    .line 2464
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 2465
    if-gtz v2, :cond_156

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 2466
    :cond_156
    const/high16 v3, 0x42f00000    # 120.0f

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x433e0000    # 190.0f

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    sub-int/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 2467
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v0

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2468
    invoke-virtual {v1}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 2469
    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 2470
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2471
    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .registers 7

    .line 742
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERROR: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NATIVE"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 744
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 745
    const/high16 p1, -0x1000000

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 746
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 747
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 748
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 749
    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 750
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_59

    .line 751
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 752
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 755
    :cond_59
    return-void
.end method

.method private showLoading(Ljava/lang/String;)V
    .registers 5

    .line 874
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->ensureLoadingOverlay()V

    .line 875
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    if-nez v0, :cond_8

    return-void

    .line 876
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingText:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    if-eqz p1, :cond_11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 877
    :cond_11
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 878
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_20

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadingOverlay:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->bringChildToFront(Landroid/view/View;)V

    .line 879
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loading shown: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p1, :cond_30

    const-string p1, ""

    goto :goto_38

    :cond_30
    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    :goto_38
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    return-void
.end method

.method private startDictionaryDownload(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V
    .registers 5

    .line 2474
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dictDownloadBusy:Z

    const-string v1, "Download dictionary"

    if-eqz v0, :cond_c

    .line 2475
    const-string p1, "A download is already in progress."

    invoke-direct {p0, v1, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->createTextPopup(Ljava/lang/String;Ljava/lang/String;)I

    .line 2476
    return-void

    .line 2478
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Downloading "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "..."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->createTextPopup(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 2479
    if-gez v0, :cond_2e

    return-void

    .line 2480
    :cond_2e
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dictDownloadBusy:Z

    .line 2481
    const/4 v1, -0x2

    filled-new-array {v1}, [I

    move-result-object v1

    .line 2482
    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;

    invoke-direct {v2, p0, v0, v1, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;I[ILde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V

    invoke-static {p0, p1, v2}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->download(Landroid/content/Context;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V

    .line 2498
    return-void
.end method

.method private stockLabelTemplate()Landroid/widget/TextView;
    .registers 6

    .line 3117
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate:Landroid/widget/TextView;

    if-nez v0, :cond_46

    .line 3119
    :try_start_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "light_settings_brightness"

    const-string v2, "layout"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 3120
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "light_settings_brightness_subtitle"

    const-string v3, "id"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 3121
    if-eqz v0, :cond_3d

    if-eqz v1, :cond_3d

    .line 3122
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 3123
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3124
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_3d

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate:Landroid/widget/TextView;
    :try_end_3d
    .catchall {:try_start_4 .. :try_end_3d} :catchall_3e

    .line 3128
    :cond_3d
    goto :goto_46

    .line 3126
    :catchall_3e
    move-exception v0

    .line 3127
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "label template failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3130
    :cond_46
    :goto_46
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate:Landroid/widget/TextView;

    return-object v0
.end method

.method private stockNightModeEnabled()Z
    .registers 5

    .line 2943
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "de.telekom.epub.application.ApplicationPreferencesManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 2944
    const-string v2, "getPrefIsNightmodeEnabled"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->preferencesManager()Ljava/lang/Object;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2945
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    return v0

    .line 2946
    :catchall_20
    move-exception v1

    .line 2947
    return v0
.end method

.method private switchTranslateTarget(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1248
    invoke-direct {p0, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setTranslateTarget(Ljava/lang/String;)V

    .line 1249
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I

    if-eq p1, v0, :cond_8

    return-void

    .line 1250
    :cond_8
    invoke-direct {p0, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshTranslateButtons(Ljava/lang/String;)V

    .line 1251
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;

    if-eqz v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nTranslating\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V

    .line 1252
    :cond_25
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestTranslation(ILjava/lang/String;Ljava/lang/String;)V

    .line 1253
    return-void
.end method

.method private syncCustomizeUi()V
    .registers 5

    .line 3454
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeUpdating:Z

    .line 3456
    const/4 v1, 0x0

    :try_start_4
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v2, :cond_d

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkMode:Z

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 3457
    :cond_d
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabledSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v2, :cond_16

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 3458
    :cond_16
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabledSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v2, :cond_1d

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setEnabled(Z)V

    .line 3459
    :cond_1d
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterRefreshSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v0, :cond_26

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshOnChapter:Z

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 3460
    :cond_26
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterRefreshSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v0, :cond_2f

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setEnabled(Z)V

    .line 3461
    :cond_2f
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->blackFlashSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v0, :cond_38

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshBlackFlash:Z

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 3462
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_47

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->contrastIndex:I

    const/16 v3, 0x38

    invoke-static {v2, v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clampInt(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3463
    :cond_47
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_56

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    const/16 v3, 0x14

    invoke-static {v2, v1, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clampInt(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3464
    :cond_56
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_5f

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 3465
    :cond_5f
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesValue:Landroid/widget/TextView;

    if-eqz v0, :cond_73

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z

    if-eqz v2, :cond_6e

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I

    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesTitleText(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_70

    :cond_6e
    const-string v2, "Full page refresh / off"

    :goto_70
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_73
    .catchall {:try_start_4 .. :try_end_73} :catchall_77

    .line 3467
    :cond_73
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeUpdating:Z

    .line 3468
    nop

    .line 3469
    return-void

    .line 3467
    :catchall_77
    move-exception v0

    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeUpdating:Z

    .line 3468
    throw v0
.end method

.method private syncLastReadToLibrary(Z)V
    .registers 12

    .line 700
    const-string v0, "TOLINO_NATIVE"

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z

    if-nez v1, :cond_7

    return-void

    .line 702
    :cond_7
    :try_start_7
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 703
    if-nez v1, :cond_c

    return-void

    .line 704
    :cond_c
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_b8

    .line 705
    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_17

    return-void

    .line 706
    :cond_17
    :try_start_17
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setBookmarkForDeliverable()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_1c

    :catchall_1b
    move-exception v4

    .line 707
    :goto_1c
    :try_start_1c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_b8

    .line 709
    :try_start_20
    const-string v6, "de.telekom.epub.business.http.LastModifiedTimestampManager"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 710
    const-string v7, "getDeltaTime"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v8, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v6, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 711
    instance-of v7, v6, Ljava/lang/Long;

    if-eqz v7, :cond_43

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6
    :try_end_40
    .catchall {:try_start_20 .. :try_end_40} :catchall_42

    add-long/2addr v4, v6

    goto :goto_43

    .line 712
    :catchall_42
    move-exception v6

    :cond_43
    :goto_43
    nop

    .line 713
    :try_start_44
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 714
    const-string v7, "lastReadingDate"

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v6, v7, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 715
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v4

    .line 716
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v5

    .line 717
    if-lez v4, :cond_7d

    if-lez v5, :cond_7d

    .line 718
    const-string v7, "currentPage"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 719
    const-string v7, "pageCount"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 720
    const-string v7, "progress"

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 722
    :cond_7d
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v7

    invoke-virtual {v7, v6, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 723
    if-eqz p1, :cond_89

    invoke-static {p0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    .line 724
    :cond_89
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "last read updated: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " page="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b7
    .catchall {:try_start_44 .. :try_end_b7} :catchall_b8

    .line 727
    goto :goto_be

    .line 725
    :catchall_b8
    move-exception p1

    .line 726
    const-string v1, "last read update failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 728
    :goto_be
    return-void
.end method

.method private syncTypographyUi()V
    .registers 7

    .line 1550
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyUpdating:Z

    .line 1552
    const/4 v1, 0x0

    :try_start_4
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v2, :cond_d

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphOn:Z

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 1553
    :cond_d
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    if-eqz v2, :cond_16

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedStyleOn:Z

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 1554
    :cond_16
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLangValue:Landroid/widget/TextView;

    if-eqz v2, :cond_36

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLangLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  >"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1555
    :cond_36
    const/4 v2, 0x0

    :goto_37
    const/4 v3, 0x3

    if-ge v2, v3, :cond_65

    .line 1556
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraOptions:[Landroid/view/View;

    aget-object v3, v3, v2

    if-eqz v3, :cond_4e

    sget-object v4, Lde/telekom/epub/ui/activities/NativeReaderActivity;->PARA_STEPS:[I

    aget v4, v4, v2

    iget v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraSpacingPct:I

    if-ne v4, v5, :cond_4a

    const/4 v4, 0x1

    goto :goto_4b

    :cond_4a
    const/4 v4, 0x0

    :goto_4b
    invoke-virtual {v3, v4}, Landroid/view/View;->setSelected(Z)V

    .line 1557
    :cond_4e
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->indentOptions:[Landroid/view/View;

    aget-object v3, v3, v2

    if-eqz v3, :cond_62

    sget-object v4, Lde/telekom/epub/ui/activities/NativeReaderActivity;->INDENT_STEPS:[I

    aget v4, v4, v2

    iget v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->firstIndentPct:I

    if-ne v4, v5, :cond_5e

    const/4 v4, 0x1

    goto :goto_5f

    :cond_5e
    const/4 v4, 0x0

    :goto_5f
    invoke-virtual {v3, v4}, Landroid/view/View;->setSelected(Z)V
    :try_end_62
    .catchall {:try_start_4 .. :try_end_62} :catchall_69

    .line 1555
    :cond_62
    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    .line 1560
    :cond_65
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyUpdating:Z

    .line 1561
    nop

    .line 1562
    return-void

    .line 1560
    :catchall_69
    move-exception v0

    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyUpdating:Z

    .line 1561
    goto :goto_6e

    :goto_6d
    throw v0

    :goto_6e
    goto :goto_6d
.end method

.method private toBitmap([BII)Landroid/graphics/Bitmap;
    .registers 12

    .line 612
    if-eqz p1, :cond_36

    array-length v0, p1

    mul-int v1, p2, p3

    mul-int/lit8 v2, v1, 0x4

    if-lt v0, v2, :cond_36

    .line 615
    new-array v0, v1, [I

    .line 616
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    if-ge v2, v1, :cond_2f

    .line 617
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    .line 618
    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    .line 619
    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    and-int/lit16 v6, v6, 0xff

    .line 620
    shl-int/lit8 v4, v4, 0x10

    const/high16 v7, -0x1000000

    or-int/2addr v4, v7

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    or-int/2addr v4, v6

    aput v4, v0, v2

    .line 616
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x4

    goto :goto_d

    .line 622
    :cond_2f
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, p2, p3, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 613
    :cond_36
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "render returned no pixel data"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_3f

    :goto_3e
    throw p1

    :goto_3f
    goto :goto_3e
.end method

.method private typographyLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 1518
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1519
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1520
    const/high16 p1, -0x1000000

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1521
    nop

    .line 1522
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->stockLabelTemplate()Landroid/widget/TextView;

    move-result-object p1

    .line 1523
    if-eqz p1, :cond_19

    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    .line 1524
    :goto_1a
    const/4 v1, 0x0

    if-nez p1, :cond_23

    const-string p1, "sans-serif"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 1525
    :cond_23
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1526
    const/high16 p1, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1527
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1528
    return-object v0
.end method

.method private updateChromeAndMenu()V
    .registers 2

    .line 758
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->onPageChanged(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 759
    :try_start_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateChapterPosition()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    goto :goto_8

    :catchall_7
    move-exception v0

    .line 760
    :goto_8
    :try_start_8
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setBookmarkForDeliverable()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_d

    :catchall_c
    move-exception v0

    .line 761
    :goto_d
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveProgress()V

    .line 762
    return-void
.end method

.method private updateHandleDrag(FF)V
    .registers 10

    .line 1118
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    if-eqz v0, :cond_4e

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    if-nez v1, :cond_9

    goto :goto_4e

    .line 1119
    :cond_9
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderView;->viewToPageX(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 1120
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderView;->viewToPageY(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1121
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragX:I

    if-ltz p1, :cond_33

    sub-int p1, v4, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/4 p2, 0x4

    if-ge p1, p2, :cond_33

    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragY:I

    sub-int p1, v5, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-ge p1, p2, :cond_33

    return-void

    .line 1122
    :cond_33
    iput v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragX:I

    .line 1123
    iput v5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->lastDragY:I

    .line 1124
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I

    add-int/lit8 v6, p1, 0x1

    iput v6, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I

    .line 1125
    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragAnchorX:I

    .line 1126
    iget v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragAnchorY:I

    .line 1127
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;IIIII)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1144
    return-void

    .line 1118
    :cond_4e
    :goto_4e
    return-void
.end method

.method private static zeroMargin(Landroid/view/View;Z)V
    .registers 4

    .line 1509
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1510
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez v1, :cond_9

    return-void

    .line 1511
    :cond_9
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1512
    const/4 v1, 0x0

    if-eqz p1, :cond_11

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_13

    .line 1513
    :cond_11
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1514
    :goto_13
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1515
    return-void
.end method


# virtual methods
.method protected finishReader(Z)V
    .registers 3

    .line 2765
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveProgress()V

    .line 2766
    :try_start_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->setBookmarkForDeliverable()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    goto :goto_8

    :catchall_7
    move-exception v0

    .line 2767
    :goto_8
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncLastReadToLibrary(Z)V

    .line 2768
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->finishReader(Z)V

    .line 2769
    return-void
.end method

.method public getCurrentChapterTitle()Ljava/lang/String;
    .registers 4

    .line 2708
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 2709
    const-string v1, ""

    if-eqz v0, :cond_22

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_22

    .line 2710
    :cond_d
    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I

    move-result v2

    .line 2711
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v0

    .line 2712
    if-nez v0, :cond_20

    goto :goto_21

    :cond_20
    move-object v1, v0

    :goto_21
    return-object v1

    .line 2709
    :cond_22
    :goto_22
    return-object v1
.end method

.method public getCurrentChapterTocListIndex()I
    .registers 2

    .line 2703
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I

    move-result v0

    return v0
.end method

.method public getCurrentPageLocation()Ljava/lang/String;
    .registers 3

    .line 2542
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "native:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentPageNumber()I
    .registers 2

    .line 2532
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    if-lez v0, :cond_9

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public getNextChapter()I
    .registers 3

    .line 2717
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 2718
    if-eqz v0, :cond_1c

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_1c

    .line 2719
    :cond_b
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I

    move-result v1

    .line 2720
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge v1, v0, :cond_1b

    add-int/lit8 v1, v1, 0x1

    :cond_1b
    return v1

    .line 2718
    :cond_1c
    :goto_1c
    const/4 v0, 0x0

    return v0
.end method

.method public getPageCount()D
    .registers 3

    .line 2537
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    int-to-double v0, v0

    return-wide v0
.end method

.method public getPreviousChapter()I
    .registers 3

    .line 2725
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 2726
    const/4 v1, 0x0

    if-eqz v0, :cond_17

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_17

    .line 2727
    :cond_c
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I

    move-result v0

    .line 2728
    if-lez v0, :cond_16

    add-int/lit8 v1, v0, -0x1

    :cond_16
    return v1

    .line 2726
    :cond_17
    :goto_17
    return v1
.end method

.method public getRemainingPages()I
    .registers 6

    .line 2733
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 2734
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    const/4 v2, 0x0

    if-gtz v1, :cond_8

    return v2

    .line 2735
    :cond_8
    nop

    .line 2736
    if-eqz v0, :cond_2e

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2e

    .line 2737
    iget v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->chapterIndexForPage(I)I

    move-result v3

    .line 2738
    add-int/lit8 v3, v3, 0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2e

    .line 2739
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    .line 2742
    :cond_2e
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    sub-int/2addr v1, v0

    .line 2743
    if-gez v1, :cond_34

    goto :goto_35

    :cond_34
    move v2, v1

    .line 2744
    :goto_35
    return v2
.end method

.method public getSizeOfTocList()I
    .registers 2

    .line 2684
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 2685
    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getTocList()Ljava/util/List;
    .registers 2

    .line 2678
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->tocList:Ljava/util/List;

    .line 2679
    if-nez v0, :cond_9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_9
    return-object v0
.end method

.method public isAfterLastPage()Z
    .registers 4

    .line 2662
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    if-lez v0, :cond_b

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-lt v1, v0, :cond_b

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :goto_c
    return v2
.end method

.method protected isOnDocumentEndPosition()Z
    .registers 4

    .line 2667
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    const/4 v1, 0x0

    if-gtz v0, :cond_6

    return v1

    .line 2668
    :cond_6
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getCurrentPageNumber()I

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    add-int/lit8 v2, v2, -0x4

    if-lt v0, v2, :cond_11

    const/4 v1, 0x1

    :cond_11
    return v1
.end method

.method protected isTapEnabled()Z
    .registers 2

    .line 2673
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->touchEnabled:Z

    return v0
.end method

.method public navigateToLocation(Ljava/lang/String;)V
    .registers 3

    .line 2562
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->navigateToLocation(Ljava/lang/String;Z)V

    .line 2563
    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .line 2567
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->navigateToLocation(Ljava/lang/String;Z)V

    .line 2568
    if-eqz p2, :cond_9

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 2569
    :cond_9
    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Z)V
    .registers 3

    .line 2573
    if-nez p1, :cond_3

    return-void

    .line 2574
    :cond_3
    nop

    .line 2575
    const-string p2, "native:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 2576
    const/4 p2, 0x7

    :try_start_d
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_16

    goto :goto_18

    :catchall_16
    move-exception p1

    .line 2578
    :cond_17
    const/4 p1, -0x1

    :goto_18
    if-ltz p1, :cond_1d

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->goToPage0(I)V

    .line 2579
    :cond_1d
    return-void
.end method

.method public navigateToPage(D)V
    .registers 3

    .line 2547
    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-int p1, p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->goToPage0(I)V

    .line 2548
    return-void
.end method

.method public navigateToPage(DZ)V
    .registers 4

    .line 2552
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->navigateToPage(D)V

    .line 2553
    return-void
.end method

.method protected nextPage()V
    .registers 2

    .line 2583
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->leftHandModeActivated:Z

    if-eqz v0, :cond_c

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->goToPage0(I)V

    goto :goto_13

    .line 2584
    :cond_c
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->goToPage0(I)V

    .line 2585
    :goto_13
    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 2519
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_8

    .line 2520
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dismissPopup()V

    .line 2521
    return-void

    .line 2523
    :cond_8
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    if-eqz v0, :cond_10

    .line 2524
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 2525
    return-void

    .line 2527
    :cond_10
    invoke-super {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onBackPressed()V

    .line 2528
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    .line 3475
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 3476
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$53;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$53;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    const-wide/16 v1, 0x96

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3482
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 229
    const-string v0, "TOLINO_NATIVE"

    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onCreate(Landroid/os/Bundle;)V

    .line 231
    :try_start_5
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->loadCustomizationPrefs()V

    .line 232
    invoke-static {}, Lde/telekom/epub/ui/activities/UserFonts;->ensureDir()Ljava/io/File;

    .line 233
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->darkMode:Z

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applySystemNightMode(Z)V

    .line 234
    const-string p1, "webview"

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getId(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    .line 235
    if-nez p1, :cond_26

    .line 236
    const-string p1, "webview container not found"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_50

    .line 238
    :cond_26
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 239
    new-instance p1, Lde/telekom/epub/ui/activities/NativeReaderView;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/NativeReaderView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    .line 240
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/NativeReaderView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$2;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/NativeReaderView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 248
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->webviewBox:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 249
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->ensureSelectionBar()V

    .line 250
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->ensureLoadingOverlay()V

    .line 252
    :goto_50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->resolveBookPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    .line 253
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NativeReaderActivity path="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    if-nez p1, :cond_78

    .line 255
    const-string p1, "This book has no local EPUB file."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showError(Ljava/lang/String;)V

    .line 256
    return-void

    .line 258
    :cond_78
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 259
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_a9

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result p1

    if-nez p1, :cond_8c

    goto :goto_a9

    .line 263
    :cond_8c
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->readStyle()Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object p1

    .line 264
    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderW:I

    .line 265
    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->renderH:I

    .line 266
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    .line 267
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;

    invoke-direct {v3, p0, p1, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$3;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 316
    goto :goto_e2

    .line 260
    :cond_a9
    :goto_a9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot read the book file:\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->bookPath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showError(Ljava/lang/String;)V
    :try_end_c1
    .catchall {:try_start_5 .. :try_end_c1} :catchall_c2

    .line 261
    return-void

    .line 313
    :catchall_c2
    move-exception p1

    .line 314
    const-string v1, "onCreate failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Native reader error:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->showError(Ljava/lang/String;)V

    .line 317
    :goto_e2
    return-void
.end method

.method protected onDestroy()V
    .registers 4

    .line 3486
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z

    .line 3487
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I

    .line 3488
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->cancelLongPress()V

    .line 3489
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 3490
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dismissPopup()V

    .line 3491
    :try_start_11
    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->closeAll()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    goto :goto_16

    :catchall_15
    move-exception v0

    .line 3492
    :goto_16
    :try_start_16
    invoke-static {}, Lde/telekom/epub/ui/activities/TranslateClient;->clearCache()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1b

    :catchall_1a
    move-exception v0

    .line 3493
    :goto_1b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 3494
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;

    .line 3495
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    .line 3497
    :try_start_25
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$54;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$54;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2f
    .catchall {:try_start_25 .. :try_end_2f} :catchall_30

    .line 3505
    goto :goto_34

    .line 3503
    :catchall_30
    move-exception v0

    .line 3504
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->release()V

    .line 3506
    :goto_34
    :try_start_34
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_3a

    goto :goto_3b

    :catchall_3a
    move-exception v0

    .line 3507
    :goto_3b
    :try_start_3b
    invoke-super {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onDestroy()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_47

    :catchall_3f
    move-exception v0

    const-string v1, "TOLINO_NATIVE"

    const-string v2, "super.onDestroy failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3508
    :goto_47
    return-void
.end method

.method public onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .registers 4

    .line 2782
    if-eqz p2, :cond_4

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 2783
    :cond_4
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V

    .line 2784
    return-void
.end method

.method public onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    .registers 4

    .line 2788
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    if-nez v0, :cond_c

    .line 2789
    :try_start_4
    invoke-static {}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getDefaultSettings()Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_b

    goto :goto_c

    :catchall_b
    move-exception v0

    .line 2791
    :cond_c
    :goto_c
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    .line 2792
    :try_start_12
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontSizeCategory(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_18

    goto :goto_19

    :catchall_18
    move-exception p1

    .line 2794
    :cond_19
    :goto_19
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    .line 2795
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 2504
    const/4 v0, 0x4

    if-ne p1, v0, :cond_14

    .line 2505
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupLayer:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    .line 2506
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->dismissPopup()V

    .line 2507
    return v1

    .line 2509
    :cond_c
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z

    if-eqz v0, :cond_14

    .line 2510
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearSelection()V

    .line 2511
    return v1

    .line 2514
    :cond_14
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onPageSelectedFromSeekbar(D)V
    .registers 3

    .line 2557
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->navigateToPage(D)V

    .line 2558
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 2773
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveProgress()V

    .line 2774
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncLastReadToLibrary(Z)V

    .line 2775
    invoke-super {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onPause()V

    .line 2776
    return-void
.end method

.method protected onTriggeredPageTurn(Z)V
    .registers 2

    .line 2595
    if-nez p1, :cond_3

    return-void

    .line 2596
    :cond_3
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->leftHandModeActivated:Z

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->previousPage()V

    goto :goto_e

    .line 2597
    :cond_b
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->nextPage()V

    .line 2598
    :goto_e
    return-void
.end method

.method public previousPage()V
    .registers 2

    .line 2589
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->leftHandModeActivated:Z

    if-eqz v0, :cond_c

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->goToPage0(I)V

    goto :goto_13

    .line 2590
    :cond_c
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->goToPage0(I)V

    .line 2591
    :goto_13
    return-void
.end method

.method protected setBookmarkForDeliverable()V
    .registers 4

    .line 2750
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 2751
    if-eqz v0, :cond_38

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    if-lez v1, :cond_38

    .line 2752
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 2753
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    .line 2754
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "native:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 2755
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->currentPage0:I

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageCount:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setProgress(F)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    .line 2759
    :cond_38
    goto :goto_41

    .line 2757
    :catchall_39
    move-exception v0

    .line 2758
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "setBookmark failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2760
    :goto_41
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveProgress()V

    .line 2761
    return-void
.end method

.method protected showFontDialog()V
    .registers 5

    .line 1396
    invoke-super {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showFontDialog()V

    .line 1397
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1410
    return-void
.end method

.method protected showInBookLightDialog()V
    .registers 5

    .line 2896
    invoke-super {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showInBookLightDialog()V

    .line 2897
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$42;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$42;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2900
    return-void
.end method
