.class public Lde/telekom/epub/ui/views/TxtView;
.super Landroid/widget/TextView;
.source "TxtView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/TxtView$TxtViewListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static final TEXT_BUFFER_MONITOR:Ljava/lang/Object;


# instance fields
.field private backgroundColorSpan:Landroid/text/style/BackgroundColorSpan;

.field private currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

.field private currentFontSize:F

.field private currentLineSpacingMultiplier:F

.field private currentPage:I

.field private currentTypeface:Landroid/graphics/Typeface;

.field private doTextUpdate:Z

.field private firstTextLayoutInitialization:Z

.field private highlights:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public inFastTurnMode:Z

.field private isInitialized:Z

.field private isLayouted:Z

.field private isLoading:Z

.field private lastFrameSize:I

.field public lastRefreshTimestamp:J

.field private final lineSpacingAdd:F

.field private onFatalErrorOccurredListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

.field private orientationChanged:Z

.field private pageTurned:Z

.field private pages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private refreshCounter:I

.field private final refreshCounterThreshold:I

.field private startIndex:I

.field private textBuffer:Ljava/lang/StringBuffer;

.field private txtViewListener:Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

.field private final viewPort:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 78
    const-class v0, Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/TxtView;->LOG_TAG:Ljava/lang/String;

    .line 106
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/views/TxtView;->TEXT_BUFFER_MONITOR:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 119
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 80
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isInitialized:Z

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isLayouted:Z

    .line 83
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->viewPort:Landroid/graphics/Rect;

    const/4 v0, -0x1

    .line 87
    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    .line 88
    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    const/4 v0, 0x0

    .line 89
    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    const/4 v0, 0x0

    .line 90
    iput-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    .line 93
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->lastFrameSize:I

    .line 94
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounter:I

    .line 96
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    .line 97
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounterThreshold:I

    const v1, 0x3f99999a    # 1.2f

    .line 98
    iput v1, p0, Lde/telekom/epub/ui/views/TxtView;->lineSpacingAdd:F

    .line 99
    iput v1, p0, Lde/telekom/epub/ui/views/TxtView;->currentLineSpacingMultiplier:F

    const/4 v1, 0x1

    .line 100
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/TxtView;->doTextUpdate:Z

    .line 101
    iput-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->onFatalErrorOccurredListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    .line 102
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/TxtView;->firstTextLayoutInitialization:Z

    .line 107
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    .line 108
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->orientationChanged:Z

    .line 109
    iput-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->backgroundColorSpan:Landroid/text/style/BackgroundColorSpan;

    .line 120
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TxtView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 143
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 80
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isInitialized:Z

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isLayouted:Z

    .line 83
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->viewPort:Landroid/graphics/Rect;

    const/4 p2, -0x1

    .line 87
    iput p2, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    .line 88
    iput p2, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    const/4 p2, 0x0

    .line 89
    iput p2, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    const/4 p2, 0x0

    .line 90
    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    .line 93
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->lastFrameSize:I

    .line 94
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounter:I

    .line 96
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounterThreshold:I

    const v0, 0x3f99999a    # 1.2f

    .line 98
    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->lineSpacingAdd:F

    .line 99
    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentLineSpacingMultiplier:F

    const/4 v0, 0x1

    .line 100
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->doTextUpdate:Z

    .line 101
    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->onFatalErrorOccurredListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    .line 102
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->firstTextLayoutInitialization:Z

    .line 107
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    .line 108
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->orientationChanged:Z

    .line 109
    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->backgroundColorSpan:Landroid/text/style/BackgroundColorSpan;

    .line 144
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TxtView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 159
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 80
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isInitialized:Z

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isLayouted:Z

    .line 83
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->viewPort:Landroid/graphics/Rect;

    const/4 p2, -0x1

    .line 87
    iput p2, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    .line 88
    iput p2, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    const/4 p2, 0x0

    .line 89
    iput p2, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    const/4 p2, 0x0

    .line 90
    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    .line 93
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->lastFrameSize:I

    .line 94
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounter:I

    .line 96
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p3

    .line 97
    invoke-virtual {p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounterThreshold:I

    const p3, 0x3f99999a    # 1.2f

    .line 98
    iput p3, p0, Lde/telekom/epub/ui/views/TxtView;->lineSpacingAdd:F

    .line 99
    iput p3, p0, Lde/telekom/epub/ui/views/TxtView;->currentLineSpacingMultiplier:F

    const/4 p3, 0x1

    .line 100
    iput-boolean p3, p0, Lde/telekom/epub/ui/views/TxtView;->doTextUpdate:Z

    .line 101
    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->onFatalErrorOccurredListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    .line 102
    iput-boolean p3, p0, Lde/telekom/epub/ui/views/TxtView;->firstTextLayoutInitialization:Z

    .line 107
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    .line 108
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->orientationChanged:Z

    .line 109
    iput-object p2, p0, Lde/telekom/epub/ui/views/TxtView;->backgroundColorSpan:Landroid/text/style/BackgroundColorSpan;

    .line 160
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TxtView;->init()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/TxtView;)Ljava/lang/StringBuffer;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 44
    sget-object v0, Lde/telekom/epub/ui/views/TxtView;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/views/TxtView;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lde/telekom/epub/ui/views/TxtView;->firstTextLayoutInitialization:Z

    return p0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/views/TxtView;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->firstTextLayoutInitialization:Z

    return p1
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/views/TxtView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TxtView;->updateTextViewAppearance()V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/views/TxtView;)I
    .locals 0

    .line 44
    iget p0, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    return p0
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/views/TxtView;I)I
    .locals 0

    .line 44
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    return p1
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/views/TxtView;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isLoading:Z

    return p1
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/views/TxtView$TxtViewListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/views/TxtView;->txtViewListener:Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/views/TxtView;)I
    .locals 0

    .line 44
    iget p0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/views/TxtView;)Landroid/graphics/Rect;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/views/TxtView;->viewPort:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/views/TxtView;)F
    .locals 0

    .line 44
    iget p0, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/views/TxtView;)Landroid/graphics/Typeface;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/utils/DocumentFontSettings;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/views/TxtView;)F
    .locals 0

    .line 44
    iget p0, p0, Lde/telekom/epub/ui/views/TxtView;->currentLineSpacingMultiplier:F

    return p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/views/TxtView;)Ljava/util/List;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/views/TxtView;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 44
    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/views/TxtView;->onFatalErrorOccurredListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/views/TxtView;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lde/telekom/epub/ui/views/TxtView;->doTextUpdate:Z

    return p0
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/views/TxtView;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->doTextUpdate:Z

    return p1
.end method

.method private formatAndUpdateTextAsync(Z)V
    .locals 1

    .line 174
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->isInitialized:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->isLayouted:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->viewPort:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->isLoading:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 178
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->doTextUpdate:Z

    .line 179
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->isLoading:Z

    .line 180
    new-instance v0, Lde/telekom/epub/ui/views/TxtView$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/views/TxtView$1;-><init>(Lde/telekom/epub/ui/views/TxtView;Z)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 288
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TxtView$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    :goto_0
    return-void
.end method

.method private getHightlightedText(Landroid/util/Pair;)Landroid/text/SpannableString;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/text/SpannableString;"
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    .line 310
    iget-object v1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ge v1, v0, :cond_5

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v1, v0, :cond_0

    goto/16 :goto_2

    .line 313
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 314
    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 315
    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    if-eqz v2, :cond_4

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 320
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView;->backgroundColorSpan:Landroid/text/style/BackgroundColorSpan;

    if-nez v2, :cond_2

    .line 321
    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    const/16 v3, 0xb4

    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    iput-object v2, p0, Lde/telekom/epub/ui/views/TxtView;->backgroundColorSpan:Landroid/text/style/BackgroundColorSpan;

    .line 323
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 324
    invoke-direct {p0, v3, p1}, Lde/telekom/epub/ui/views/TxtView;->isHightlightOnPage(Landroid/util/Pair;Landroid/util/Pair;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 325
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sub-int/2addr v4, v5

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 326
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int/2addr v7, v3

    add-int/2addr v7, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 327
    iget-object v6, p0, Lde/telekom/epub/ui/views/TxtView;->backgroundColorSpan:Landroid/text/style/BackgroundColorSpan;

    invoke-virtual {v1, v6, v4, v3, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_0

    :cond_4
    :goto_1
    return-object v1

    :cond_5
    :goto_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private init()V
    .locals 1

    .line 418
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getTextSize()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    .line 419
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method private isHightlightOnPage(Landroid/util/Pair;Landroid/util/Pair;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 456
    iget-object v0, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_1

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-lt p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private setBorderFrame()V
    .locals 5

    .line 564
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v0

    .line 565
    sget-object v1, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    if-eq v0, v1, :cond_0

    .line 566
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FrameSizeType;->toPixel()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 568
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingLeft()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/TxtView;->lastFrameSize:I

    sub-int/2addr v1, v2

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingRight()I

    move-result v3

    iget v4, p0, Lde/telekom/epub/ui/views/TxtView;->lastFrameSize:I

    sub-int/2addr v3, v4

    add-int/2addr v3, v0

    .line 569
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingBottom()I

    move-result v4

    .line 568
    invoke-super {p0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 570
    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->lastFrameSize:I

    return-void
.end method

.method private setGravity(Lde/telekom/epub/ui/types/TextAlignType;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 586
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    .line 587
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 589
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->CENTER:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p1, 0x11

    .line 590
    invoke-super {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_1

    .line 591
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->RIGHT:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x5

    .line 592
    invoke-super {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x3

    .line 588
    invoke-super {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    :cond_3
    :goto_1
    return-void
.end method

.method private updateTextViewAppearance()V
    .locals 4

    .line 691
    sget-object v0, Lde/telekom/epub/ui/views/TxtView;->LOG_TAG:Ljava/lang/String;

    const-string v1, "updateTextViewAppearance()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    float-to-double v0, v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-float v0, v0

    const/4 v1, 0x0

    invoke-super {p0, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 693
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    invoke-super {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 694
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/TxtView;->setGravity(Lde/telekom/epub/ui/types/TextAlignType;)V

    .line 695
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentLineSpacingMultiplier:F

    const v1, 0x3f99999a    # 1.2f

    invoke-super {p0, v1, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-void
.end method


# virtual methods
.method public addHighlight(Landroid/util/Pair;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    if-nez v0, :cond_0

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    .line 168
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public getCurrentPage()I
    .locals 1

    .line 296
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    return v0
.end method

.method public getCurrentPageText()Ljava/lang/String;
    .locals 1

    .line 304
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TxtView;->getPageText(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
    .locals 1

    .line 704
    new-instance v0, Lde/telekom/epub/ui/views/TxtView$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/TxtView$2;-><init>(Lde/telekom/epub/ui/views/TxtView;)V

    return-object v0
.end method

.method public getPageCount()I
    .locals 1

    .line 338
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 341
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public getPageEndPosition()I
    .locals 2

    .line 350
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    if-ltz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 353
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public getPageIndexes(I)Landroid/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 358
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gt p1, v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 361
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPageNumberForIndex(I)I
    .locals 5

    .line 371
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 375
    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 376
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-lt p1, v4, :cond_1

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge p1, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method public getPageStartPosition()I
    .locals 2

    .line 391
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    if-ltz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 394
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public getPageText(I)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-ltz p1, :cond_3

    .line 399
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt p1, v1, :cond_3

    iget-object v1, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 402
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    .line 403
    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 404
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    .line 405
    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    if-gt v2, v1, :cond_1

    goto :goto_0

    .line 407
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-le p1, v0, :cond_2

    .line 408
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result p1

    .line 410
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1, p1}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    return-object v0
.end method

.method public initializeTxtView(Ljava/lang/StringBuffer;I)V
    .locals 1

    if-eqz p1, :cond_1

    .line 435
    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->textBuffer:Ljava/lang/StringBuffer;

    const/4 v0, -0x1

    if-le p2, v0, :cond_0

    .line 436
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result p1

    if-ge p2, p1, :cond_0

    .line 437
    iput p2, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 439
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    :goto_0
    const/4 p1, 0x1

    .line 441
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isInitialized:Z

    .line 442
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/TxtView;->formatAndUpdateTextAsync(Z)V

    return-void

    .line 433
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "textBuffer is not allowed to be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public invalidate()V
    .locals 2

    .line 451
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    return-void
.end method

.method public isOnCurrentPage(I)Z
    .locals 4

    .line 469
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    const/4 v1, 0x0

    if-ltz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-gt v0, v2, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 472
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    iget v2, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 473
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lt p1, v2, :cond_1

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge p1, v0, :cond_1

    return v3

    :cond_1
    :goto_0
    return v1
.end method

.method public navigateToIndex(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eq p1, v1, :cond_1

    .line 489
    iget-object v1, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v1, :cond_1

    .line 490
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 491
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lt p1, v3, :cond_0

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge p1, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 498
    :cond_1
    :goto_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TxtView;->showPage(I)Z

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 507
    invoke-super/range {p0 .. p5}, Landroid/widget/TextView;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    .line 508
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getWidth()I

    move-result p1

    if-lez p1, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getHeight()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    .line 509
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->isLayouted:Z

    .line 510
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->viewPort:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Rect;->set(IIII)V

    const/4 p1, 0x0

    .line 511
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/TxtView;->formatAndUpdateTextAsync(Z)V

    :cond_0
    return-void
.end method

.method public redrawCurrentPage()V
    .locals 3

    .line 517
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    if-ltz v0, :cond_4

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_4

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 520
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 521
    iget-boolean v1, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 522
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    .line 523
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/TxtView;->startIndex:I

    .line 525
    :cond_1
    iget-boolean v1, p0, Lde/telekom/epub/ui/views/TxtView;->orientationChanged:Z

    if-eqz v1, :cond_2

    .line 526
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/TxtView;->orientationChanged:Z

    const/high16 v1, -0x1000000

    .line 527
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/TxtView;->setTextColor(I)V

    .line 530
    :cond_2
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/TxtView;->getHightlightedText(Landroid/util/Pair;)Landroid/text/SpannableString;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 532
    sget-object v1, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/TxtView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 535
    :cond_3
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounter:I

    iget v1, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounterThreshold:I

    if-ne v0, v1, :cond_4

    .line 536
    iput v2, p0, Lde/telekom/epub/ui/views/TxtView;->refreshCounter:I

    .line 537
    invoke-static {p0, v2}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method public removeHightlight(IZ)V
    .locals 1

    .line 552
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 555
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->highlights:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    if-eqz p2, :cond_1

    .line 557
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->redrawCurrentPage()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setErrorListener(Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;)V
    .locals 0

    .line 575
    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->onFatalErrorOccurredListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    return-void
.end method

.method public setOrientationChanged(Z)V
    .locals 0

    .line 130
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->orientationChanged:Z

    return-void
.end method

.method public setPageTurned(Z)V
    .locals 0

    .line 125
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    return-void
.end method

.method public setTextAppearanceValues(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V
    .locals 1

    .line 604
    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 605
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 607
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    goto :goto_0

    .line 609
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getTextSize()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSize:F

    .line 611
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 613
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    goto :goto_1

    .line 615
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentTypeface:Landroid/graphics/Typeface;

    .line 617
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 618
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 619
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result p1

    const v0, 0x3e4ccccd    # 0.2f

    add-float/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentLineSpacingMultiplier:F

    goto :goto_2

    :cond_2
    const p1, 0x3f99999a    # 1.2f

    .line 621
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentLineSpacingMultiplier:F

    .line 623
    :goto_2
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TxtView;->setBorderFrame()V

    const/4 p1, 0x1

    .line 624
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/TxtView;->formatAndUpdateTextAsync(Z)V

    return-void
.end method

.method public setTxtViewListener(Lde/telekom/epub/ui/views/TxtView$TxtViewListener;)V
    .locals 0

    .line 635
    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->txtViewListener:Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

    return-void
.end method

.method public showNextPage()Z
    .locals 2

    const/4 v0, 0x1

    .line 646
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    .line 647
    iget v1, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/TxtView;->showPage(I)Z

    move-result v0

    return v0
.end method

.method public showPage(I)Z
    .locals 3

    .line 661
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView;->pages:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-ltz p1, :cond_3

    .line 664
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-le p1, v0, :cond_1

    goto :goto_0

    .line 668
    :cond_1
    iput p1, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    .line 669
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TxtView;->redrawCurrentPage()V

    .line 671
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView;->txtViewListener:Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

    if-eqz p1, :cond_2

    .line 672
    iget v0, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/views/TxtView$TxtViewListener;->onPageChanged(I)V

    :cond_2
    return v2

    :cond_3
    :goto_0
    return v1
.end method

.method public showPreviousPage()Z
    .locals 2

    const/4 v0, 0x1

    .line 685
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView;->pageTurned:Z

    .line 686
    iget v1, p0, Lde/telekom/epub/ui/views/TxtView;->currentPage:I

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/TxtView;->showPage(I)Z

    move-result v0

    return v0
.end method
