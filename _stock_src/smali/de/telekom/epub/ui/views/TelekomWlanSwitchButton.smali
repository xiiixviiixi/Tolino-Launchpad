.class public Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;
.super Lde/telekom/epub/ui/views/TelekomSwitchButton;
.source "TelekomWlanSwitchButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/TelekomWlanSwitchButton$MyGestureListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const-class v0, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 98
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 20
    sget-object v0, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method protected initUiAndGestureDetection(Landroid/content/Context;)V
    .locals 2

    .line 103
    new-instance v0, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton$MyGestureListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton$MyGestureListener;-><init>(Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;Lde/telekom/epub/ui/views/TelekomWlanSwitchButton$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    .line 104
    new-instance v0, Landroidx/core/view/GestureDetectorCompat;

    iget-object v1, p0, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->mGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    invoke-direct {v0, p1, v1}, Landroidx/core/view/GestureDetectorCompat;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->mDetector:Landroidx/core/view/GestureDetectorCompat;

    return-void
.end method
