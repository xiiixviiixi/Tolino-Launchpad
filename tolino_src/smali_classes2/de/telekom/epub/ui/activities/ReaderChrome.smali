.class public final Lde/telekom/epub/ui/activities/ReaderChrome;
.super Ljava/lang/Object;
.source "ReaderChrome.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ReaderChrome$DividerGapDrawable;,
        Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;,
        Lde/telekom/epub/ui/activities/ReaderChrome$DropdownBgDrawable;
    }
.end annotation


# static fields
.field private static final WHITE:I = -0x1

.field private static activeButton:Landroid/view/View;

.field private static activeMenu:Ljava/lang/String;

.field private static cachedPageView:Landroid/widget/ImageView;

.field private static dividerGap:Landroid/view/View;

.field private static dividerLeft:Landroid/view/View;

.field private static dividerRight:Landroid/view/View;

.field private static final imageCache:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static lastTouchX:F

.field private static lastTouchY:F

.field private static maskedDialogRoot:Landroid/view/View;

.field private static origBottom:I

.field private static final origDialogBg:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static origLeft:I

.field private static final origPadding:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "[I>;"
        }
    .end annotation
.end field

.field private static origRight:I

.field private static origSaved:Z

.field private static origTop:I

.field private static statusReceiver:Landroid/content/BroadcastReceiver;

.field private static statusRegistered:Z

.field private static swipeConsumed:Z

.field private static swipeStartY:F

.field private static swipeTracking:Z

.field private static touchCatcher:Landroid/view/View;

.field private static touchHooked:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->imageCache:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origPadding:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origDialogBg:Ljava/util/WeakHashMap;

    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lde/telekom/epub/ui/activities/ReaderChrome;->lastTouchX:F

    sput v0, Lde/telekom/epub/ui/activities/ReaderChrome;->lastTouchY:F

    sput v0, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeStartY:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideCachedPage()V

    return-void
.end method

.method static synthetic access$100()Landroid/view/View;
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeButton:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->refreshFontSelections(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$1102(F)F
    .locals 0

    sput p0, Lde/telekom/epub/ui/activities/ReaderChrome;->lastTouchX:F

    return p0
.end method

.method static synthetic access$1202(F)F
    .locals 0

    sput p0, Lde/telekom/epub/ui/activities/ReaderChrome;->lastTouchY:F

    return p0
.end method

.method static synthetic access$1300(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->installTouchHook(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updateStatus(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1500(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Landroid/app/Activity;Landroid/view/View;II)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/ReaderChrome;->positionSelMenu(Landroid/app/Activity;Landroid/view/View;II)V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updatePage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->updateDivider(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->toggleRotation(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->toggleFontMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->toggleLightMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method static synthetic access$800()Ljava/lang/String;
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->clearActiveMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method private static activateMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeButton:Landroid/view/View;

    if-eqz v0, :cond_0

    if-eq v0, p2, :cond_0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setActiveBorder(Landroid/view/View;Z)V

    :cond_0
    sput-object p1, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    sput-object p2, Lde/telekom/epub/ui/activities/ReaderChrome;->activeButton:Landroid/view/View;

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setActiveBorder(Landroid/view/View;Z)V

    :cond_1
    invoke-static {p0, p2}, Lde/telekom/epub/ui/activities/ReaderChrome;->updateDivider(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/view/View;)V

    if-eqz p2, :cond_2

    nop

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderChrome$12;

    invoke-direct {v1, p2, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$12;-><init>(Landroid/view/View;Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_2
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->showCatcher(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)V

    const-string p2, "font"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "fontSettingsDialog"

    goto :goto_0

    :cond_3
    const-string v0, "inBookLightSettingsDialog"

    :goto_0
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->getDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    const-string v1, "light"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->tuneLightDialog(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    :cond_4
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->tuneFontDialog(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    :cond_5
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideDialogHeader(Landroid/app/Dialog;)V

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->stretchDialogRoot(Landroid/app/Dialog;)V

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->maskDialogTopBorder(Landroid/app/Dialog;)V

    return-void
.end method

.method private static varargs applyFontGroupSelection(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7

    nop

    nop

    array-length v0, p3

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v2

    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v1, v0, :cond_4

    aget-object v5, p3, v1

    const-string v6, "id"

    invoke-static {p0, v5, v6}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v3, v6

    :cond_2
    invoke-virtual {v6}, Landroid/view/View;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v2, 0x1

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-nez v2, :cond_5

    if-eqz v3, :cond_5

    invoke-virtual {v3, v4}, Landroid/view/View;->setSelected(Z)V

    :cond_5
    return-void
.end method

.method private static applyFullscreen(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x200

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    const/16 v0, 0x500

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    const/16 v0, 0x706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static applyHeaderOffset(Landroid/app/Activity;ZI)V
    .locals 1

    nop

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/4 p1, 0x2

    if-lt p2, p1, :cond_2

    const-string p1, "reader_overlay_top"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p2

    if-gtz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :cond_1
    :goto_0
    if-gtz p2, :cond_3

    const/16 p1, 0x3b

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result p2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :cond_3
    :goto_1
    const-string p1, "reader_content_column"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v0, p2, v0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setMargins(Landroid/view/View;IIII)Z

    return-void
.end method

.method private static applyMargins(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;ZZ)V
    .locals 7

    sget-boolean v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origSaved:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->saveOriginalMargins(Landroid/app/Activity;)V

    :cond_0
    sget v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origTop:I

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x22

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v0

    :goto_0
    sget v1, Lde/telekom/epub/ui/activities/ReaderChrome;->origBottom:I

    if-lez v1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v1, 0x1f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v1

    :goto_1
    const-string v2, "webview"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_3

    return-void

    :cond_3
    const/4 v3, 0x0

    if-eqz p1, :cond_5

    invoke-static {v2, v3, v3, v3, v3}, Lde/telekom/epub/ui/activities/ReaderChrome;->setMargins(Landroid/view/View;IIII)Z

    instance-of p0, v2, Landroid/view/ViewGroup;

    if-eqz p0, :cond_4

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-lez p0, :cond_4

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v3, v3, v3, v3}, Lde/telekom/epub/ui/activities/ReaderChrome;->setMargins(Landroid/view/View;IIII)Z

    :cond_4
    return-void

    :cond_5
    const/16 p1, 0xa

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result p1

    const-string v4, "reader_thin_top"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/ReaderChrome;->barHeight(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v5

    sub-int v5, v0, v5

    add-int/2addr v5, p1

    const-string v6, "reader_thin_bottom"

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/ReaderChrome;->barHeight(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v6

    sub-int/2addr v1, v6

    add-int/2addr v1, p1

    if-eqz p2, :cond_6

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/ReaderChrome;->layoutHeight(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p2

    sub-int/2addr v0, p2

    add-int v5, v0, p1

    move v1, p1

    :cond_6
    if-gez v5, :cond_7

    const/4 v5, 0x0

    :cond_7
    if-gez v1, :cond_8

    const/4 v1, 0x0

    :cond_8
    sget p2, Lde/telekom/epub/ui/activities/ReaderChrome;->origLeft:I

    add-int/2addr p2, p1

    sget v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origRight:I

    add-int/2addr v0, p1

    invoke-static {v2, p2, v5, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setMargins(Landroid/view/View;IIII)Z

    nop

    :try_start_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object p1

    if-eqz p1, :cond_9

    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FrameSizeType;->toPixel()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_9
    const/4 p0, 0x0

    :goto_2
    goto :goto_3

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    :goto_3
    instance-of p1, v2, Landroid/view/ViewGroup;

    if-eqz p1, :cond_a

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_a

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    instance-of v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_a

    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-static {p1, p0, v0, p0, p2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setMargins(Landroid/view/View;IIII)Z

    :cond_a
    return-void
.end method

.method private static attachMenuDismiss(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/ReaderChrome$9;

    invoke-direct {v0, p2, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$9;-><init>(Ljava/lang/String;Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method

.method private static barHeight(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_1

    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v0, :cond_1

    iget p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    return p0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static batteryName(Landroid/app/Activity;)Ljava/lang/String;
    .locals 5

    const-string v0, "head_battery_full"

    :try_start_0
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "status"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "level"

    invoke-virtual {p0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "scale"

    const/16 v4, 0x64

    invoke-virtual {p0, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    if-gtz p0, :cond_1

    const/16 p0, 0x64

    :cond_1
    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, p0

    const/4 p0, 0x2

    if-ne v1, p0, :cond_2

    const-string p0, "head_battery_charging"

    move-object v0, p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x5

    if-gt v2, p0, :cond_3

    const-string p0, "head_battery_empty"

    move-object v0, p0

    goto :goto_0

    :cond_3
    const/16 p0, 0x14

    if-gt v2, p0, :cond_4

    const-string p0, "head_battery_low"

    move-object v0, p0

    goto :goto_0

    :cond_4
    const/16 p0, 0x32

    if-gt v2, p0, :cond_5

    const-string p0, "head_battery_medium1"

    move-object v0, p0

    goto :goto_0

    :cond_5
    const/16 p0, 0x5a

    if-gt v2, p0, :cond_6

    const-string p0, "head_battery_medium2"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    goto :goto_0

    :cond_6
    nop

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    return-object v0
.end method

.method private static borderThickness(Landroid/content/Context;)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static clearActiveMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 3

    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    sget-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->activeButton:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setActiveBorder(Landroid/view/View;Z)V

    :cond_0
    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeButton:Landroid/view/View;

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updateDivider(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/view/View;)V

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->showCatcher(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)V

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->restoreDialogTopBorder()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updateStatus(Landroid/app/Activity;)V

    return-void
.end method

.method private static collapse(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_2

    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method private static createTouchCatcher(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 3

    :try_start_0
    const-string v0, "readium_viewer_activity"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v2, Lde/telekom/epub/ui/activities/ReaderChrome$8;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$8;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    sput-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    :goto_0
    return-void
.end method

.method private static dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    const-string v0, "fontSettingsDialog"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->getDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    const-string v0, "inBookLightSettingsDialog"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->getDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_2

    :try_start_1
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :cond_2
    :goto_1
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->clearActiveMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static fixCover(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 2

    :try_start_0
    const-string v0, "webview"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/webkit/WebView;

    if-nez v1, :cond_1

    return-void

    :cond_1
    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentPageNumber()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_2

    return-void

    :cond_2
    const-string p0, "javascript:(function(){try{var f=document.getElementById(\'epubContentIframe\');var d=f&&f.contentDocument;if(!d||!d.body)return;var de=d.documentElement;var b=d.body;de.style.margin=\'0\';de.style.padding=\'0\';de.style.height=\'100%\';de.style.width=\'100%\';b.style.margin=\'0\';b.style.padding=\'0\';b.style.height=\'100%\';b.style.width=\'100%\';var c=d.querySelector(\'.x-ebookmaker-cover\');if(c){c.style.height=\'100%\';c.style.width=\'100%\';c.style.margin=\'0\';c.style.padding=\'0\';c.style.display=\'flex\';c.style.alignItems=\'center\';c.style.justifyContent=\'center\';c.style.overflow=\'hidden\';}var s=d.querySelector(\'svg\');if(s){s.setAttribute(\'preserveAspectRatio\',\'xMidYMid meet\');s.style.width=\'100%\';s.style.height=\'100%\';s.style.maxWidth=\'100%\';s.style.maxHeight=\'100%\';s.style.display=\'block\';}var ig=d.querySelectorAll(\'.x-ebookmaker-cover img, body > img, body > div > img\');for(var i=0;i<ig.length;i++){var g=ig[i];g.style.width=\'auto\';g.style.height=\'auto\';g.style.maxWidth=\'100%\';g.style.maxHeight=\'100%\';g.style.objectFit=\'contain\';g.style.display=\'block\';g.style.margin=\'auto\';}}catch(e){}})()"

    invoke-virtual {v0, p0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    :goto_1
    return-void
.end method

.method private static getDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)Landroid/app/Dialog;
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-class v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Landroid/app/Dialog;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/app/Dialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method public static handleTopSwipe(Landroid/app/Activity;Landroid/view/MotionEvent;)Z
    .locals 6

    instance-of v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v2, v2, 0xa

    const/16 v3, 0x30

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "act="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " y="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " top="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " track="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-boolean v5, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeTracking:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "TOLINO_GEST"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x1

    if-nez v3, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    sput p0, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeStartY:F

    int-to-float p1, v2

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    sput-boolean v4, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeTracking:Z

    sput-boolean v1, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeConsumed:Z

    return v4

    :cond_2
    sget-boolean v2, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeTracking:Z

    if-nez v2, :cond_3

    return v1

    :cond_3
    const/4 v2, 0x2

    if-ne v3, v2, :cond_5

    sget-boolean v1, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeConsumed:Z

    if-nez v1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sget v2, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeStartY:F

    sub-float/2addr v1, v2

    int-to-float p0, p0

    cmpl-float p0, v1, p0

    if-lez p0, :cond_4

    sput-boolean v4, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeConsumed:Z

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "swipe triggered dy="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sget v1, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeStartY:F

    sub-float/2addr p1, v1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->showHeader(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    :cond_4
    return v4

    :cond_5
    if-eq v3, v4, :cond_7

    const/4 p0, 0x3

    if-ne v3, p0, :cond_6

    goto :goto_1

    :cond_6
    return v4

    :cond_7
    :goto_1
    sput-boolean v1, Lde/telekom/epub/ui/activities/ReaderChrome;->swipeTracking:Z

    return v4

    :cond_8
    :goto_2
    return v1
.end method

.method private static headerHeight(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I
    .locals 1

    const-string v0, "reader_overlay_top"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-gtz v0, :cond_1

    const/16 v0, 0x3b

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v0

    :cond_1
    return v0
.end method

.method private static hideCachedPage()V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->cachedPageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    sput-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->cachedPageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/16 v2, 0x8

    :try_start_0
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method private static hideDialogHeader(Landroid/app/Dialog;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_2

    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    :cond_2
    instance-of p0, v1, Landroid/view/ViewGroup;

    if-nez p0, :cond_3

    return-void

    :cond_3
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-nez p0, :cond_4

    return-void

    :cond_4
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_5

    return-void

    :cond_5
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_6

    return-void

    :cond_6
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    const/16 v1, 0x8

    if-eqz p0, :cond_7

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_8

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    return-void
.end method

.method private static hideLegacyViews(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "dogearDrawableView"

    const/16 v1, 0x8

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "pageNumberView"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "viewer_head_menu"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "viewer_navigation_menu_chapter_bar"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "viewer_page_navigation_menu"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->collapse(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static installTouchHook(Landroid/app/Activity;)V
    .locals 4

    sget-boolean v0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchHooked:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "webview"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/webkit/WebView;

    if-eqz v1, :cond_1

    new-instance p0, Lde/telekom/epub/ui/activities/ReaderChrome$13;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReaderChrome$13;-><init>()V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/4 p0, 0x1

    sput-boolean p0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchHooked:Z

    return-void

    :cond_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderChrome$14;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$14;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static isLightOn(Landroid/content/Context;)Z
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "de.telekom.epub.ui.lightSettings.LightSettingsController"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isFrontLightEnabled"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v0

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v0

    const/4 p0, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private static layoutHeight(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_1

    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v0, :cond_1

    iget p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    return p0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    :goto_0
    return p1
.end method

.method private static maskDialogTopBorder(Landroid/app/Dialog;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_2

    return-void

    :cond_2
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_3

    return-void

    :cond_3
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_4

    return-void

    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origDialogBg:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_6

    return-void

    :cond_6
    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->restoreDialogTopBorder()V

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderChrome$DropdownBgDrawable;

    invoke-direct {v1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome$DropdownBgDrawable;-><init>(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    sput-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->maskedDialogRoot:Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    return-void
.end method

.method public static onDestroy(Landroid/app/Activity;)V
    .locals 2

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideCachedPage()V

    instance-of v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-eqz v0, :cond_0

    :try_start_0
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeButton:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerLeft:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerGap:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerRight:Landroid/view/View;

    sget-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_2

    if-eqz p0, :cond_1

    :try_start_1
    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_2

    :cond_1
    :goto_1
    nop

    :goto_2
    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->statusReceiver:Landroid/content/BroadcastReceiver;

    const/4 p0, 0x0

    sput-boolean p0, Lde/telekom/epub/ui/activities/ReaderChrome;->statusRegistered:Z

    :cond_2
    return-void
.end method

.method public static onMenuHidden(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 2

    instance-of v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-string v0, "reader_overlay_top"

    const/16 v1, 0x8

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "viewer_page_navigation_menu_seekbar_area"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updatePage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method public static onMenuVisible(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 2

    instance-of v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideLegacyViews(Landroid/app/Activity;)V

    const-string v0, "reader_overlay_top"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updatePage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method public static onNavigationMenuHidden(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 2

    instance-of v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const-string v0, "viewer_page_navigation_menu_seekbar_area"

    const/16 v1, 0x8

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "viewer_navigation_menu_chapter_bar"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method public static onNavigationMenuShown(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 2

    instance-of v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideLegacyViews(Landroid/app/Activity;)V

    const-string v0, "viewer_page_navigation_menu_seekbar_area"

    const/16 v1, 0x8

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "viewer_page_navigation_menu_keyboard"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updatePage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method public static onPageChanged(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 1

    instance-of v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideCachedPage()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideLegacyViews(Landroid/app/Activity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updatePage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method public static onSelectionStarted(Landroid/app/Activity;II)V
    .locals 7

    const-string v0, ","

    if-nez p0, :cond_0

    return-void

    :cond_0
    nop

    nop

    :try_start_0
    const-string v1, "webview"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v3, 0x2

    new-array v3, v3, [I

    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationInWindow([I)V

    aget v1, v3, v2

    add-int/2addr v1, p1

    const/4 v4, 0x1

    aget v3, v3, v4

    add-int/2addr v3, p2

    move v4, v1

    move v5, v3

    goto :goto_0

    :cond_1
    move v4, p1

    move v5, p2

    :goto_0
    nop

    nop

    const-string v1, "TOLINO_SEL"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onSelectionStarted passed="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " use="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    filled-new-array {v2}, [I

    move-result-object v2

    new-instance p2, Lde/telekom/epub/ui/activities/ReaderChrome$16;

    move-object v0, p2

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/ReaderChrome$16;-><init>(Landroid/app/Activity;[ILandroid/os/Handler;II)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    return-void
.end method

.method private static positionSelMenu(Landroid/app/Activity;Landroid/view/View;II)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x2

    new-array v3, v2, [I

    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget v6, v3, v4

    sub-int v6, p2, v6

    const/4 v7, 0x1

    aget v3, v3, v7

    sub-int v3, p3, v3

    move-object v8, v1

    check-cast v8, Landroid/view/ViewGroup;

    invoke-virtual {v8, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v10

    const/4 v11, 0x4

    invoke-static {v0, v11}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v12

    const/16 v13, 0x8

    invoke-static {v0, v13}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v14, 0x12

    invoke-static {v0, v14}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v0

    sub-int v14, v3, v0

    add-int/2addr v0, v3

    sub-int v15, v9, v12

    sub-int v11, v15, v0

    sub-int v2, v14, v12

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pos rel="

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ","

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " sel="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " boxH="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " root="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " below="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " above="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TOLINO_SEL"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    add-int v3, v8, v13

    if-lt v11, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    if-lt v2, v3, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    if-lt v11, v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "moveTo"

    const/4 v7, 0x3

    const/4 v9, 0x5

    if-eqz v2, :cond_5

    add-int/2addr v0, v13

    add-int v2, v0, v8

    if-le v2, v15, :cond_3

    sub-int v0, v15, v8

    :cond_3
    if-ge v0, v12, :cond_4

    goto :goto_1

    :cond_4
    move v12, v0

    :goto_1
    :try_start_1
    new-instance v0, Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v10, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    new-array v8, v9, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v8, v2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x1

    aput-object v2, v8, v10

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x2

    aput-object v2, v8, v10

    const-class v2, Landroid/graphics/Rect;

    aput-object v2, v8, v7

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x4

    aput-object v2, v8, v10

    invoke-virtual {v3, v4, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v9, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    const/4 v4, 0x1

    aput-object v5, v3, v4

    const/4 v4, 0x2

    aput-object v5, v3, v4

    aput-object v0, v3, v7

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x4

    aput-object v0, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_5
    sub-int/2addr v14, v13

    sub-int/2addr v14, v8

    if-ge v14, v12, :cond_6

    goto :goto_2

    :cond_6
    move v12, v14

    :goto_2
    add-int v0, v12, v8

    if-le v0, v15, :cond_7

    sub-int v12, v15, v8

    :cond_7
    new-instance v0, Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v10, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    new-array v8, v9, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v8, v2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x1

    aput-object v2, v8, v10

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x2

    aput-object v2, v8, v10

    const-class v2, Landroid/graphics/Rect;

    aput-object v2, v8, v7

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x4

    aput-object v2, v8, v10

    invoke-virtual {v3, v4, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v9, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    aput-object v6, v4, v8

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const/4 v6, 0x2

    aput-object v5, v4, v6

    aput-object v0, v4, v7

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v5, 0x4

    aput-object v0, v4, v5

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "layoutContextMenuIndicator"

    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-virtual {v3, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v2, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_3
    goto :goto_4

    :catchall_0
    move-exception v0

    :goto_4
    return-void
.end method

.method private static prepareHeader(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 8

    :try_start_0
    const-string v0, "reader_overlay_top"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    return-void

    :cond_0
    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v3

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->borderThickness(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v4, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerLeft:Landroid/view/View;

    const/high16 v6, -0x1a000000

    invoke-virtual {v4, v6}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v4, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerGap:Landroid/view/View;

    new-instance v7, Lde/telekom/epub/ui/activities/ReaderChrome$DividerGapDrawable;

    invoke-direct {v7, v3}, Lde/telekom/epub/ui/activities/ReaderChrome$DividerGapDrawable;-><init>(I)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v4, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerRight:Landroid/view/View;

    invoke-virtual {v4, v6}, Landroid/view/View;->setBackgroundColor(I)V

    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerLeft:Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerGap:Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerRight:Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v1, v5, v5}, Lde/telekom/epub/ui/activities/ReaderChrome;->setDividerWidths(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static prepareMenuWindow(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDimAmount(F)V

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v2, 0x33

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v2, 0x0

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->headerHeight(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I

    move-result p0

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-virtual {p1, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static refreshFontSelections(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
    .locals 9

    const-string v0, "viewer_menu_font_frame_m"

    const-string v1, "viewer_menu_font_align_left"

    const-string v2, "viewer_menu_font_lineheight_m"

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x3

    :try_start_0
    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "viewer_menu_font_lineheight_s"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const/4 v5, 0x1

    aput-object v2, v4, v5

    const-string v7, "viewer_menu_font_lineheight_l"

    const/4 v8, 0x2

    aput-object v7, v4, v8

    invoke-static {p0, p1, v2, v4}, Lde/telekom/epub/ui/activities/ReaderChrome;->applyFontGroupSelection(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;[Ljava/lang/String;)V

    new-array v2, v3, [Ljava/lang/String;

    const-string v4, "viewer_menu_font_align_justify"

    aput-object v4, v2, v6

    aput-object v1, v2, v5

    const-string v4, "viewer_menu_font_align_center"

    aput-object v4, v2, v8

    invoke-static {p0, p1, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->applyFontGroupSelection(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;[Ljava/lang/String;)V

    new-array v1, v3, [Ljava/lang/String;

    const-string v2, "viewer_menu_font_frame_s"

    aput-object v2, v1, v6

    aput-object v0, v1, v5

    const-string v2, "viewer_menu_font_frame_l"

    aput-object v2, v1, v8

    invoke-static {p0, p1, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->applyFontGroupSelection(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static registerStatus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 2

    sget-boolean v0, Lde/telekom/epub/ui/activities/ReaderChrome;->statusRegistered:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderChrome$15;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$15;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    sput-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 p0, 0x1

    sput-boolean p0, Lde/telekom/epub/ui/activities/ReaderChrome;->statusRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    sput-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->statusReceiver:Landroid/content/BroadcastReceiver;

    const/4 p0, 0x0

    sput-boolean p0, Lde/telekom/epub/ui/activities/ReaderChrome;->statusRegistered:Z

    :goto_0
    return-void
.end method

.method private static restoreDialogTopBorder()V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->maskedDialogRoot:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->origDialogBg:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    sget-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->maskedDialogRoot:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->maskedDialogRoot:Landroid/view/View;

    return-void
.end method

.method private static restorePadding(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origPadding:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    const/4 v3, 0x2

    aget v3, v0, v3

    const/4 v4, 0x3

    aget v0, v0, v4

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    :cond_1
    return-void
.end method

.method private static rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static saveOriginalMargins(Landroid/app/Activity;)V
    .locals 1

    sget-boolean v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origSaved:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "webview"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez v0, :cond_2

    return-void

    :cond_2
    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sput v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origLeft:I

    iget v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sput v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origTop:I

    iget v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    sput v0, Lde/telekom/epub/ui/activities/ReaderChrome;->origRight:I

    iget p0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    sput p0, Lde/telekom/epub/ui/activities/ReaderChrome;->origBottom:I

    const/4 p0, 0x1

    sput-boolean p0, Lde/telekom/epub/ui/activities/ReaderChrome;->origSaved:Z

    return-void
.end method

.method private static setActiveBorder(Landroid/view/View;Z)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->restorePadding(Landroid/view/View;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez p1, :cond_3

    if-gtz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->borderThickness(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float p1, p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-instance v2, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;

    invoke-direct {v2, v0, v1, p1}, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;-><init>(III)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->restorePadding(Landroid/view/View;)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method private static setDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;Landroid/app/Dialog;)V
    .locals 1

    :try_start_0
    const-class v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static setDividerWidths(III)V
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerLeft:Landroid/view/View;

    invoke-static {v0, p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setViewWidth(Landroid/view/View;I)V

    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerGap:Landroid/view/View;

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setViewWidth(Landroid/view/View;I)V

    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerRight:Landroid/view/View;

    invoke-static {p0, p2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setViewWidth(Landroid/view/View;I)V

    return-void
.end method

.method private static setImage(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->imageCache:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v1, "drawable"

    invoke-static {p0, p2, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_2

    move-object v1, p1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0, p1, p2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method private static setMargins(Landroid/view/View;IIII)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez v2, :cond_1

    return v0

    :cond_1
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v2, p1, :cond_2

    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v2, p2, :cond_2

    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-ne v2, p3, :cond_2

    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-ne v2, p4, :cond_2

    return v0

    :cond_2
    iput p1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput p2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput p3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput p4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    const/4 p0, 0x1

    return p0
.end method

.method private static setViewWidth(Landroid/view/View;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, p1, :cond_2

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method private static setVis(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eq p1, p2, :cond_0

    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public static setup(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 14

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->applyFullscreen(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->showCachedPage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->activeButton:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerLeft:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerGap:Landroid/view/View;

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerRight:Landroid/view/View;

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->saveOriginalMargins(Landroid/app/Activity;)V

    const-string v1, "viewer_head_menu"

    const/16 v2, 0x8

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v1, "dogearDrawableView"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v1, "pageNumberView"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v1, "viewer_navigation_menu_chapter_bar"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "reader_overlay_top"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "reader_thin_top"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "reader_thin_bottom"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->collapse(Landroid/app/Activity;Ljava/lang/String;)V

    const-string v3, "viewer_page_navigation_menu"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/ReaderChrome;->collapse(Landroid/app/Activity;Ljava/lang/String;)V

    const-string v3, "home_activity_main_menu_button_local_cloud"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "home_activity_main_menu_button_search_layout"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "home_activity_main_menu_button_search"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "light_button_in_home_activity"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "viewer_main_menu_button_bookmarks"

    invoke-static {p0, v3, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "home_activity_notes_back"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    :cond_1
    if-eqz v0, :cond_2

    const/16 v5, 0xc

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    :cond_2
    new-instance v0, Lde/telekom/epub/ui/activities/ReaderChrome$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$2;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    const-string v0, "viewer_main_menu_button_reflow_text"

    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "home_activity_main_menu_right_icons"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v3, v0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_6

    check-cast v0, Landroid/view/ViewGroup;

    const-string v5, "viewer_main_menu_button_rotate"

    const-string v6, "reader_header_chapter"

    const-string v7, "reader_header_font"

    const-string v8, "viewer_main_menu_button_brightness"

    const-string v9, "home_activity_wifi_button"

    const-string v10, "home_activity_battery_button"

    const-string v11, "viewer_main_menu_button_search"

    filled-new-array/range {v5 .. v11}, [Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x2e

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/16 v6, 0x38

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/4 v7, 0x0

    :goto_0
    const/4 v8, 0x7

    if-ge v7, v8, :cond_6

    aget-object v8, v3, v7

    invoke-static {p0, v8}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    if-nez v8, :cond_4

    goto :goto_1

    :cond_4
    sget-object v9, Lde/telekom/epub/ui/activities/ReaderChrome;->origPadding:Ljava/util/WeakHashMap;

    invoke-virtual {v8}, Landroid/view/View;->getPaddingLeft()I

    move-result v10

    invoke-virtual {v8}, Landroid/view/View;->getPaddingTop()I

    move-result v11

    invoke-virtual {v8}, Landroid/view/View;->getPaddingRight()I

    move-result v12

    invoke-virtual {v8}, Landroid/view/View;->getPaddingBottom()I

    move-result v13

    filled-new-array {v10, v11, v12, v13}, [I

    move-result-object v10

    invoke-virtual {v9, v8, v10}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    if-eqz v9, :cond_5

    invoke-virtual {v9, v8}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_5
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    nop

    new-instance v9, Lde/telekom/epub/ui/activities/ReaderChrome$3;

    invoke-direct {v9, v8, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$3;-><init>(Landroid/view/View;Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v8, v9}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_6
    const-string v0, "viewer_main_menu_button_rotate"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_7

    new-instance v3, Lde/telekom/epub/ui/activities/ReaderChrome$4;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$4;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    const-string v0, "reader_header_font"

    invoke-static {p0, v0, v4}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "reader_header_chapter"

    invoke-static {p0, v3, v4}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    new-instance v4, Lde/telekom/epub/ui/activities/ReaderChrome$5;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$5;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_8
    const-string v0, "viewer_main_menu_button_brightness"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_9

    new-instance v4, Lde/telekom/epub/ui/activities/ReaderChrome$6;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$6;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_9
    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a

    new-instance v3, Lde/telekom/epub/ui/activities/ReaderChrome$7;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$7;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a
    const-string v0, "viewer_page_navigation_menu_seekbar_area"

    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "viewer_page_navigation_menu_keyboard"

    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->prepareHeader(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->createTouchCatcher(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->registerStatus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updatePage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method private static showCoverFallback(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/widget/ImageView;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_fail

    if-nez p2, :cond_1

    :cond_fail
    return v0

    :cond_1
    :try_start_0
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v1

    :cond_3
    if-nez v1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    invoke-virtual {v2, v1}, Lde/telekom/epub/provider/CoverImageProvider;->getFromBitmapManager(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_5

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    sput-object p1, Lde/telekom/epub/ui/activities/ReaderChrome;->cachedPageView:Landroid/widget/ImageView;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lde/telekom/epub/ui/activities/ReaderChrome$1;

    invoke-direct {v2}, Lde/telekom/epub/ui/activities/ReaderChrome$1;-><init>()V

    const-wide/16 v3, 0x1388

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    return v0

    :cond_5
    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v1

    return v0
.end method

.method private static showCachedPage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 9

    move-object v7, p0

    const-string v0, ""

    :try_start_0
    const-string v1, "readium_viewer_activity_start_image"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/ImageView;

    if-nez v2, :cond_0

    return-void

    :cond_0
    check-cast v1, Landroid/widget/ImageView;

    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez p0, :cond_1

    return-void

    :cond_1
    move-object v8, p0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    nop

    const/4 v3, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getDeliverableIdSanitized"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    move-object p0, v0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    move-object p0, v0

    :goto_1
    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v2, :cond_3

    move-object v2, v0

    :cond_3
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "[^a-zA-Z_0-9]"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ".tolino/screenshots/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "/READIUM"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :fast_cover

    :cond_4
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :fast_cover

    :cond_5
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    sput-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->cachedPageView:Landroid/widget/ImageView;

    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lde/telekom/epub/ui/activities/ReaderChrome$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/ReaderChrome$1;-><init>()V

    const-wide/16 v1, 0x1388

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :goto_2
    return-void

    :fast_cover
    invoke-static {v7, v1, v8}, Lde/telekom/epub/ui/activities/ReaderChrome;->showCoverFallback(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/widget/ImageView;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    return-void
.end method

.method private static showCatcher(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const-string v1, "reader_overlay_top"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-gtz v1, :cond_2

    const/16 v1, 0x3b

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result v1

    :cond_2
    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v2, p0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_3

    move-object v2, p0

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v3, v1, :cond_3

    iput v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sget-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    invoke-virtual {v1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    const/16 v0, 0x8

    :goto_1
    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eq p0, v0, :cond_5

    sget-object p0, Lde/telekom/epub/ui/activities/ReaderChrome;->touchCatcher:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    return-void
.end method

.method private static showHeader(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showHeader visible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isMenuVisible:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_GEST"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isMenuVisible:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const/4 v2, 0x0

    :try_start_0
    const-class v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v4, "toggleMenusVisibility"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "showHeader invoked visible="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isMenuVisible:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "showHeader toggle failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_1
    const-class v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v4, "makeMenuVisible"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "showHeader makeMenuVisible visible="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isMenuVisible:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "showHeader makeMenuVisible failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static stretchDialogRoot(Landroid/app/Dialog;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    nop

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v2

    const/4 v2, 0x0

    :goto_2
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_3

    :cond_3
    move-object p0, v1

    :goto_3
    if-eqz p0, :cond_4

    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    :cond_4
    instance-of p0, v1, Landroid/view/ViewGroup;

    if-eqz p0, :cond_6

    move-object p0, v1

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-lez p0, :cond_6

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-lez v2, :cond_5

    goto :goto_4

    :cond_5
    const/4 v2, -0x1

    :goto_4
    if-eqz v0, :cond_6

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, v2, :cond_6

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_6
    goto :goto_5

    :catchall_1
    move-exception p0

    :goto_5
    return-void
.end method

.method private static toggleFontMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 12

    const-string v0, "fontSettingsDialog"

    sget-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    const-string v2, "font"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void

    :cond_0
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    :try_start_0
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->getDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    if-nez v1, :cond_1

    const-class v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v3, "currentFontSettings"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-class v4, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v5, "getReaderType"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const-string v5, "de.telekom.epub.ui.dialog.FontSettingsDialogNG"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v7, "de.telekom.epub.ui.dialog.FontSettingsDialogNG$FontChangeListener"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const-string v8, "de.telekom.epub.ui.utils.DocumentFontSettings"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const/4 v9, 0x4

    new-array v10, v9, [Ljava/lang/Class;

    const-class v11, Landroid/content/Context;

    aput-object v11, v10, v6

    aput-object v7, v10, v3

    const/4 v7, 0x2

    aput-object v8, v10, v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x3

    aput-object v8, v10, v11

    invoke-virtual {v5, v10}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    new-array v8, v9, [Ljava/lang/Object;

    aput-object p0, v8, v6

    aput-object p0, v8, v3

    aput-object v1, v8, v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v11

    invoke-virtual {v5, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Dialog;

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;Landroid/app/Dialog;)V

    :cond_1
    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->prepareMenuWindow(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showFontDialog()V

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->prepareMenuWindow(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->attachMenuDismiss(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;)V

    const-string v0, "reader_header_font"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {p0, v2, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->activateMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showFontDialog()V

    :goto_0
    return-void
.end method

.method private static toggleLightMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 8

    const-string v0, "inBookLightSettingsDialog"

    sget-object v1, Lde/telekom/epub/ui/activities/ReaderChrome;->activeMenu:Ljava/lang/String;

    const-string v2, "light"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void

    :cond_0
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->dismissMenus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    :try_start_0
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->getDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "de.telekom.epub.ui.lightSettings.DialogInBookLightSettings"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v6

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getRequestedOrientation()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Dialog;

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setDialogField(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;Landroid/app/Dialog;)V

    :cond_1
    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->prepareMenuWindow(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->attachMenuDismiss(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;)V

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showInBookLightDialog()V

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->prepareMenuWindow(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    const-string v0, "viewer_main_menu_button_brightness"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {p0, v2, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->activateMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showInBookLightDialog()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :goto_0
    return-void
.end method

.method private static toggleRotation(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 8

    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    :try_start_1
    const-string v2, "de.telekom.epub.provider.cache.BitmapCache"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getInstance"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "clear"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v2

    :goto_2
    :try_start_2
    const-class v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v4, "lastScreenOrientation"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v2

    :goto_3
    :try_start_3
    const-class v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v4, "mUserTurned"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v2

    :goto_4
    :try_start_4
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "setLastScreenOrientation"

    new-array v6, v1, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v3

    invoke-virtual {v4, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :cond_2
    goto :goto_5

    :catchall_3
    move-exception v1

    :goto_5
    :try_start_5
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->setRequestedOrientation(I)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderChrome$17;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$17;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderChrome$18;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$18;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception p0

    :goto_6
    return-void
.end method

.method private static tuneFontDialog(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
    .locals 6

    const-string v0, "id"

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "dialog_font_settings_seekbar_font_size"

    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez v3, :cond_3

    iget v3, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpl-float v3, v3, v5

    if-eqz v3, :cond_4

    :cond_3
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const-string v1, "font_settings_button_font_size_category_1_text"

    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const-string v2, "font_settings_button_font_size_category_9_text"

    invoke-static {p0, v2, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_5
    move-object v1, v3

    :goto_0
    if-eqz v2, :cond_6

    invoke-virtual {p1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    :cond_6
    nop

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_7

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    :goto_1
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_8

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v5, v1, :cond_8

    iput v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    nop

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->refreshFontSelections(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    const/16 v1, 0xa

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "viewer_menu_font_lineheight_s"

    aput-object v3, v2, v4

    const-string v3, "viewer_menu_font_lineheight_m"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_lineheight_l"

    const/4 v5, 0x2

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_align_justify"

    const/4 v5, 0x3

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_align_left"

    const/4 v5, 0x4

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_align_center"

    const/4 v5, 0x5

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_frame_s"

    const/4 v5, 0x6

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_frame_m"

    const/4 v5, 0x7

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_frame_l"

    const/16 v5, 0x8

    aput-object v3, v2, v5

    const-string v3, "viewer_menu_font_reset_checkbox"

    const/16 v5, 0x9

    aput-object v3, v2, v5

    nop

    :goto_2
    if-ge v4, v1, :cond_b

    aget-object v3, v2, v4

    invoke-static {p0, v3, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_9

    goto :goto_3

    :cond_9
    invoke-virtual {p1, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_a

    goto :goto_3

    :cond_a
    new-instance v5, Lde/telekom/epub/ui/activities/ReaderChrome$10;

    invoke-direct {v5, p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome$10;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_b
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderChrome$11;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome$11;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    const-wide/16 p0, 0x96

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_c
    goto :goto_4

    :catchall_0
    move-exception p0

    :goto_4
    return-void
.end method

.method private static tuneLightDialog(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x3

    :try_start_0
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "light_settings_reduce_brightness"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "light_settings_increase_brightness"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "light_settings_night_mode_detail_text"

    const/4 v5, 0x2

    aput-object v2, v1, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    :goto_0
    const-string v5, "id"

    const/16 v6, 0x8

    if-ge v2, v0, :cond_3

    :try_start_1
    aget-object v7, v1, v2

    invoke-static {p0, v7, v5}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const-string v0, "light_settings_extended_brightness_layout"

    invoke-static {p0, v0, v5}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {p1, p0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    :goto_2
    instance-of p1, p0, Landroid/view/ViewGroup;

    if-nez p1, :cond_5

    return-void

    :cond_5
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-le p1, v4, :cond_6

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Landroid/view/ViewGroup;

    if-nez p1, :cond_8

    return-void

    :cond_8
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_9

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    const/4 p1, 0x0

    :goto_3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_d

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_a

    goto :goto_4

    :cond_a
    if-nez p1, :cond_c

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_b

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_c
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_d
    goto :goto_5

    :catchall_0
    move-exception p0

    :goto_5
    return-void
.end method

.method private static updateDivider(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/view/View;)V
    .locals 5

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderChrome;->dividerLeft:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    const/4 p0, -0x1

    :try_start_0
    invoke-static {p0, v0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setDividerWidths(III)V

    return-void

    :cond_1
    const-string v1, "reader_overlay_top"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-gtz v2, :cond_3

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_3
    const/4 v3, 0x2

    new-array v4, v3, [I

    new-array v3, v3, [I

    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationInWindow([I)V

    if-eqz v1, :cond_4

    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationInWindow([I)V

    :cond_4
    aget v1, v4, v0

    aget v3, v3, v0

    sub-int/2addr v1, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    if-gtz p1, :cond_5

    const/16 p1, 0x2e

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->dp(Landroid/app/Activity;I)I

    move-result p1

    :cond_5
    if-gez v1, :cond_6

    const/4 v1, 0x0

    :cond_6
    if-le v1, v2, :cond_7

    move v1, v2

    :cond_7
    add-int p0, v1, p1

    if-le p0, v2, :cond_8

    sub-int p1, v2, v1

    :cond_8
    sub-int/2addr v2, v1

    sub-int/2addr v2, p1

    if-gez v2, :cond_9

    goto :goto_1

    :cond_9
    move v0, v2

    :goto_1
    invoke-static {v1, p1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setDividerWidths(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :goto_2
    return-void
.end method

.method private static updatePage(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 10

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isMenuVisible:Z

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->hideLegacyViews(Landroid/app/Activity;)V

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentPageNumber()I

    move-result v1

    nop

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPageCount()D

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    double-to-int v3, v3

    goto :goto_0

    :catchall_0
    move-exception v3

    const/4 v3, 0x0

    :goto_0
    if-gez v3, :cond_0

    const/4 v3, 0x0

    :cond_0
    const/4 v4, 0x1

    if-ge v1, v4, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v1

    :goto_1
    const/4 v6, 0x2

    const/16 v7, 0x8

    if-lt v1, v6, :cond_2

    if-nez v0, :cond_2

    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    const/16 v8, 0x8

    :goto_2
    const-string v9, "reader_thin_top"

    invoke-static {p0, v9, v8}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v9, "reader_thin_bottom"

    invoke-static {p0, v9, v8}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    if-eqz v0, :cond_3

    const/4 v8, 0x0

    goto :goto_3

    :cond_3
    const/16 v8, 0x8

    :goto_3
    const-string v9, "reader_overlay_top"

    invoke-static {p0, v9, v8}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    if-nez v0, :cond_4

    const-string v8, "viewer_page_navigation_menu_seekbar_area"

    invoke-static {p0, v8, v7}, Lde/telekom/epub/ui/activities/ReaderChrome;->setVis(Landroid/app/Activity;Ljava/lang/String;I)V

    :cond_4
    if-nez v0, :cond_5

    if-lt v1, v6, :cond_6

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updateTitle(Landroid/app/Activity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->updateStatus(Landroid/app/Activity;)V

    :cond_6
    const-string v6, "reader_thin_page"

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_8

    if-lez v3, :cond_7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_7
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    :goto_4
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    const-string v6, "reader_thin_progress"

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ProgressBar;

    if-eqz v6, :cond_c

    if-lez v3, :cond_b

    invoke-virtual {v6, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    if-le v5, v3, :cond_9

    goto :goto_5

    :cond_9
    move v3, v5

    :goto_5
    if-gez v3, :cond_a

    const/4 v3, 0x0

    :cond_a
    invoke-virtual {v6, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_6

    :cond_b
    invoke-virtual {v6, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_c
    :goto_6
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->applyHeaderOffset(Landroid/app/Activity;ZI)V

    if-gt v1, v4, :cond_d

    const/4 v2, 0x1

    :cond_d
    invoke-static {p0, v2, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->applyMargins(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;ZZ)V

    if-gt v1, v4, :cond_e

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->fixCover(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    :cond_e
    return-void
.end method

.method private static updateStatus(Landroid/app/Activity;)V
    .locals 4

    :try_start_0
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->batteryName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "reader_thin_battery"

    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setImage(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "home_activity_battery_button"

    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setImage(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    :try_start_1
    const-string v0, "viewer_main_menu_button_brightness"

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->isLightOn(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "head_light_on"

    goto :goto_1

    :cond_0
    const-string v1, "head_light_off"

    :goto_1
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->setImage(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :goto_2
    nop

    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    goto :goto_3

    :cond_1
    const/4 v2, 0x0

    goto :goto_3

    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v3, v1, :cond_3

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    const-string v1, "viewer_main_menu_button_rotate"

    if-eqz v2, :cond_4

    const-string v2, "ic_reader_rotate_landscape"

    goto :goto_4

    :cond_4
    const-string v2, "ic_reader_rotate_portrait"

    :goto_4
    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->setImage(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v1

    :goto_5
    :try_start_3
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->wifiName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "home_activity_wifi_button"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/ImageView;

    if-eqz v3, :cond_6

    const-string v3, "wifi_hidden"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 p0, 0x8

    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    :cond_5
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "drawable"

    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_6

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v2, p0}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :cond_6
    :goto_6
    goto :goto_7

    :catchall_3
    move-exception p0

    :goto_7
    return-void
.end method

.method private static updateTitle(Landroid/app/Activity;)V
    .locals 5

    const-string v0, "reader_thin_title"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    instance-of v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v2, ""

    if-nez v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    check-cast p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez p0, :cond_2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    move-object v1, v2

    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    nop

    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_5

    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorStringWesternOrder()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    goto :goto_0

    :catchall_0
    move-exception p0

    move-object v3, v2

    :goto_0
    if-nez v3, :cond_6

    goto :goto_1

    :cond_6
    move-object v2, v3

    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_7
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_8

    goto :goto_2

    :cond_8
    move-object v1, p0

    :goto_2
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    :cond_9
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a
    return-void
.end method

.method private static view(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->rid(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static wifiName(Landroid/app/Activity;)Ljava/lang/String;
    .locals 3

    const-string v0, "head_wifi_full"

    :try_start_0
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Landroid/net/wifi/WifiManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "wifi_hidden"

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    :try_start_1
    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v2

    :cond_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v2

    :cond_2
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    const-string p0, "head_wifi_disconnected"

    return-object p0

    :cond_3
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p0

    const/16 v1, -0x3c

    if-lt p0, v1, :cond_4

    return-object v0

    :cond_4
    const/16 v1, -0x46

    if-lt p0, v1, :cond_5

    const-string p0, "head_wifi_high"

    return-object p0

    :cond_5
    const/16 v1, -0x50

    if-lt p0, v1, :cond_6

    const-string p0, "head_wifi_low"

    return-object p0

    :cond_6
    const-string p0, "head_wifi_zero"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    return-object v0
.end method
