.class public Lde/telekom/epub/ui/views/TelekomSwitchButton;
.super Landroid/widget/CheckBox;
.source "TelekomSwitchButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field protected static final MIN_FLING_DISTANCE_PIXEL_SWITCH:I


# instance fields
.field private downEvent:Landroid/view/MotionEvent;

.field protected mDetector:Landroidx/core/view/GestureDetectorCompat;

.field protected mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

.field private moved:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    const-class v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->LOG_TAG:Ljava/lang/String;

    .line 26
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 27
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060127

    .line 28
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->MIN_FLING_DISTANCE_PIXEL_SWITCH:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 102
    invoke-direct {p0, p1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->downEvent:Landroid/view/MotionEvent;

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->moved:Z

    .line 103
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->initUiAndGestureDetection(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1, p2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 98
    iput-object p2, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->downEvent:Landroid/view/MotionEvent;

    const/4 p2, 0x0

    .line 99
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->moved:Z

    .line 108
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->initUiAndGestureDetection(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 112
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 98
    iput-object p2, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->downEvent:Landroid/view/MotionEvent;

    const/4 p2, 0x0

    .line 99
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->moved:Z

    .line 113
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->initUiAndGestureDetection(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 22
    sget-object v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method protected initUiAndGestureDetection(Landroid/content/Context;)V
    .locals 2

    .line 117
    invoke-static {p1}, Lde/telekom/epub/ui/utils/IconFontUtils;->createSwitchDrawable(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 118
    new-instance v0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;-><init>(Lde/telekom/epub/ui/views/TelekomSwitchButton;Lde/telekom/epub/ui/views/TelekomSwitchButton$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    .line 119
    new-instance v1, Landroidx/core/view/GestureDetectorCompat;

    invoke-direct {v1, p1, v0}, Landroidx/core/view/GestureDetectorCompat;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->mDetector:Landroidx/core/view/GestureDetectorCompat;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton;->mDetector:Landroidx/core/view/GestureDetectorCompat;

    invoke-virtual {v0, p1}, Landroidx/core/view/GestureDetectorCompat;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
