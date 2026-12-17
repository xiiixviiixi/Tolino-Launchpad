.class public Lde/telekom/epub/debug/RefreshTestActivity;
.super Landroid/app/Activity;
.source "RefreshTestActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;,
        Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;
    }
.end annotation


# static fields
.field private static final EINK_A2_MODE:I = 0x10

.field private static final EINK_AUTO_MODE:I = 0x8000

.field private static final EINK_DU_MODE:I = 0x2

.field private static final EINK_GAMMA_CORRECT:I = 0x200000

.field private static final EINK_GC16_MODE:I = 0x4

.field private static final EINK_GC4_MODE:I = 0x8

.field private static final EINK_GL16_MODE:I = 0x20

.field private static final EINK_GLD16_MODE:I = 0x80

.field private static final EINK_GLR16_MODE:I = 0x40

.field private static final EINK_GU16_MODE:I = 0x84

.field private static final EINK_MONOCHROME:I = 0x400000

.field private static final EINK_NO_MERGE:I = -0x80000000

.field private static final EINK_RECT_MODE:I = 0x400

.field private static final EINK_RUBBER_MODE:I = 0x88

.field private static final NONE:I


# instance fields
.field private currentMask:I

.field private currentMode:I

.field private refreshMaskSpinner:Landroid/widget/Spinner;

.field private refreshModeSpinner:Landroid/widget/Spinner;

.field private shouldRun:Z

.field private startButton:Landroid/widget/Button;

.field private stopButton:Landroid/widget/Button;

.field private testObject:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const v0, 0x8000

    .line 49
    iput v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->currentMode:I

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->currentMask:I

    .line 52
    iput-boolean v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->shouldRun:Z

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/debug/RefreshTestActivity;)Z
    .locals 0

    .line 22
    iget-boolean p0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->shouldRun:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/debug/RefreshTestActivity;)Landroid/view/View;
    .locals 0

    .line 22
    iget-object p0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->testObject:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I
    .locals 0

    .line 22
    iput p1, p0, Lde/telekom/epub/debug/RefreshTestActivity;->currentMode:I

    return p1
.end method

.method static synthetic access$502(Lde/telekom/epub/debug/RefreshTestActivity;I)I
    .locals 0

    .line 22
    iput p1, p0, Lde/telekom/epub/debug/RefreshTestActivity;->currentMask:I

    return p1
.end method

.method private broadcastEinkMode(I)V
    .locals 2

    .line 101
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ntx.eink_control.GLOBAL_REFRESH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "updatemode"

    .line 102
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "commandFromNtxApp"

    const/4 v1, 0x0

    .line 103
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 105
    :try_start_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 107
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private fillSpinner()V
    .locals 10

    const-string v0, "EINK_AUTO_MODE"

    const-string v1, "EINK_DU_MODE"

    const-string v2, "EINK_GC4_MODE"

    const-string v3, "EINK_A2_MODE"

    const-string v4, "EINK_GC16_MODE"

    const-string v5, "EINK_GL16_MODE"

    const-string v6, "EINK_GLR16_MODE"

    const-string v7, "EINK_GLD16_MODE"

    const-string v8, "EINK_GU16_MODE"

    const-string v9, "EINK_RUBBER_MODE"

    .line 85
    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 89
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090009

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->refreshModeSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 91
    iget-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->refreshModeSpinner:Landroid/widget/Spinner;

    new-instance v1, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;-><init>(Lde/telekom/epub/debug/RefreshTestActivity;Lde/telekom/epub/debug/RefreshTestActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const-string v0, "NONE"

    const-string v1, "EINK_NO_MERGE"

    const-string v4, "EINK_RECT_MODE"

    const-string v5, "EINK_MONOCHROME"

    const-string v6, "EINK_GAMMA_CORRECT"

    .line 92
    filled-new-array {v0, v1, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v0

    .line 95
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 96
    iget-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->refreshMaskSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 97
    iget-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->refreshMaskSpinner:Landroid/widget/Spinner;

    new-instance v1, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;

    invoke-direct {v1, p0, v3}, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;-><init>(Lde/telekom/epub/debug/RefreshTestActivity;Lde/telekom/epub/debug/RefreshTestActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private init()V
    .locals 0

    .line 70
    invoke-direct {p0}, Lde/telekom/epub/debug/RefreshTestActivity;->initViews()V

    .line 71
    invoke-direct {p0}, Lde/telekom/epub/debug/RefreshTestActivity;->fillSpinner()V

    return-void
.end method

.method private initViews()V
    .locals 2

    const v0, 0x7f080529

    .line 75
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->refreshModeSpinner:Landroid/widget/Spinner;

    const v0, 0x7f080528

    .line 76
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->refreshMaskSpinner:Landroid/widget/Spinner;

    const v0, 0x7f08052c

    .line 77
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->startButton:Landroid/widget/Button;

    const v0, 0x7f08052d

    .line 78
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->stopButton:Landroid/widget/Button;

    .line 79
    iget-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->startButton:Landroid/widget/Button;

    new-instance v1, Lde/telekom/epub/debug/-$$Lambda$RefreshTestActivity$fovGHM1Hp4FY0-8PAyZPlOlXjn0;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/-$$Lambda$RefreshTestActivity$fovGHM1Hp4FY0-8PAyZPlOlXjn0;-><init>(Lde/telekom/epub/debug/RefreshTestActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    iget-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->stopButton:Landroid/widget/Button;

    new-instance v1, Lde/telekom/epub/debug/-$$Lambda$RefreshTestActivity$hov0QPs_WUSgRZPtlWtjn_nyhXU;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/-$$Lambda$RefreshTestActivity$hov0QPs_WUSgRZPtlWtjn_nyhXU;-><init>(Lde/telekom/epub/debug/RefreshTestActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08052b

    .line 81
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->testObject:Landroid/view/View;

    return-void
.end method

.method private runTest()V
    .locals 2

    const/4 v0, 0x1

    .line 112
    iput-boolean v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->shouldRun:Z

    .line 113
    iget v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->currentMode:I

    iget v1, p0, Lde/telekom/epub/debug/RefreshTestActivity;->currentMask:I

    or-int/2addr v0, v1

    invoke-direct {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->broadcastEinkMode(I)V

    .line 115
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/debug/RefreshTestActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/RefreshTestActivity$1;-><init>(Lde/telekom/epub/debug/RefreshTestActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 136
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private stopTest()V
    .locals 1

    const/4 v0, 0x0

    .line 140
    iput-boolean v0, p0, Lde/telekom/epub/debug/RefreshTestActivity;->shouldRun:Z

    return-void
.end method


# virtual methods
.method public synthetic lambda$initViews$0$RefreshTestActivity(Landroid/view/View;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Lde/telekom/epub/debug/RefreshTestActivity;->runTest()V

    return-void
.end method

.method public synthetic lambda$initViews$1$RefreshTestActivity(Landroid/view/View;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lde/telekom/epub/debug/RefreshTestActivity;->stopTest()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 56
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b010e

    .line 57
    invoke-virtual {p0, p1}, Lde/telekom/epub/debug/RefreshTestActivity;->setContentView(I)V

    .line 58
    invoke-virtual {p0}, Lde/telekom/epub/debug/RefreshTestActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 59
    invoke-virtual {p0}, Lde/telekom/epub/debug/RefreshTestActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x4000400

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 60
    invoke-direct {p0}, Lde/telekom/epub/debug/RefreshTestActivity;->init()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    const v0, 0x8000

    .line 65
    invoke-direct {p0, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->broadcastEinkMode(I)V

    .line 66
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
