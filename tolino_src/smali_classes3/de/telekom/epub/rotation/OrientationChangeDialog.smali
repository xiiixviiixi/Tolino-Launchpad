.class public Lde/telekom/epub/rotation/OrientationChangeDialog;
.super Landroid/app/Dialog;
.source "OrientationChangeDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/rotation/OrientationChangeDialog$DialogImageClickedListener;
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final listener:Lde/telekom/epub/rotation/OrientationChangeDialog$DialogImageClickedListener;


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/rotation/OrientationChangeDialog$DialogImageClickedListener;)V
    .locals 1

    const v0, 0x7f0f01ad

    .line 33
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 34
    iput-object p2, p0, Lde/telekom/epub/rotation/OrientationChangeDialog;->listener:Lde/telekom/epub/rotation/OrientationChangeDialog$DialogImageClickedListener;

    .line 35
    iput-object p1, p0, Lde/telekom/epub/rotation/OrientationChangeDialog;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/rotation/OrientationChangeDialog;)Lde/telekom/epub/rotation/OrientationChangeDialog$DialogImageClickedListener;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/rotation/OrientationChangeDialog;->listener:Lde/telekom/epub/rotation/OrientationChangeDialog$DialogImageClickedListener;

    return-object p0
.end method

.method private calibrateRotationDialogImagePosition(Landroid/view/View;)V
    .locals 3

    .line 106
    iget-object v0, p0, Lde/telekom/epub/rotation/OrientationChangeDialog;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->isInSystemMode()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedOrientation()I

    move-result v0

    .line 108
    :goto_0
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    .line 109
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/16 v2, 0x8

    if-eq v0, v2, :cond_2

    const/16 v2, 0x9

    if-eq v0, v2, :cond_1

    goto :goto_1

    :cond_1
    const v0, 0x800013

    .line 116
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_1

    :cond_2
    const/16 v0, 0x51

    .line 122
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_1

    :cond_3
    const v0, 0x800015

    .line 113
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_1

    :cond_4
    const/16 v0, 0x31

    .line 119
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 126
    :goto_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 128
    invoke-virtual {p0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 129
    iget v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 130
    invoke-virtual {p0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_5
    return-void
.end method

.method private hideStatusBar(Landroid/view/Window;)V
    .locals 2

    .line 72
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const v0, 0x4000400

    .line 73
    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method private initPagingButtonDismissLister()V
    .locals 1

    .line 55
    new-instance v0, Lde/telekom/epub/rotation/OrientationChangeDialog$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/rotation/OrientationChangeDialog$1;-><init>(Lde/telekom/epub/rotation/OrientationChangeDialog;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-void
.end method

.method private initViews()V
    .locals 2

    const v0, 0x7f080112

    .line 84
    invoke-virtual {p0, v0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/rotation/OrientationChangeDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/rotation/OrientationChangeDialog$2;-><init>(Lde/telekom/epub/rotation/OrientationChangeDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f080111

    .line 92
    invoke-virtual {p0, v0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 93
    new-instance v1, Lde/telekom/epub/rotation/OrientationChangeDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/rotation/OrientationChangeDialog$3;-><init>(Lde/telekom/epub/rotation/OrientationChangeDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 102
    invoke-direct {p0, v0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->calibrateRotationDialogImagePosition(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 43
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 44
    invoke-virtual {p0, p1}, Lde/telekom/epub/rotation/OrientationChangeDialog;->requestWindowFeature(I)Z

    const p1, 0x7f0b008b

    .line 45
    invoke-virtual {p0, p1}, Lde/telekom/epub/rotation/OrientationChangeDialog;->setContentView(I)V

    .line 46
    invoke-direct {p0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->initViews()V

    .line 47
    invoke-virtual {p0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Window;

    invoke-direct {p0, p1}, Lde/telekom/epub/rotation/OrientationChangeDialog;->hideStatusBar(Landroid/view/Window;)V

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->initPagingButtonDismissLister()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 78
    invoke-super {p0}, Landroid/app/Dialog;->onDetachedFromWindow()V

    .line 80
    invoke-virtual {p0}, Lde/telekom/epub/rotation/OrientationChangeDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "enableSuspend"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
