.class Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;
.super Ljava/lang/Object;
.source "ClickBotDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/debug/ClickBotDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ClickerBot"
.end annotation


# static fields
.field private static instance:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;


# instance fields
.field private activity:Landroid/app/Activity;

.field private running:Z


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->running:Z

    .line 105
    iput-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;II)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->touch(II)V

    return-void
.end method

.method static synthetic access$202(Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;Z)Z
    .locals 0

    .line 90
    iput-boolean p1, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->running:Z

    return p1
.end method

.method public static getInstance(Landroid/app/Activity;)Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;
    .locals 1

    .line 98
    sget-object v0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->instance:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    if-nez v0, :cond_0

    .line 99
    new-instance v0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->instance:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    .line 101
    :cond_0
    sget-object p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->instance:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    return-object p0
.end method

.method private getMotionEvent(ZII)Landroid/view/MotionEvent;
    .locals 8

    .line 136
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 137
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    xor-int/lit8 v4, p1, 0x1

    const/4 v7, 0x0

    int-to-float v5, p2

    int-to-float v6, p3

    .line 140
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    return-object p1
.end method

.method private touch(II)V
    .locals 2

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "touch event on x:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " y:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ClickerBot"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iget-object v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v1, p1, p2}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->getMotionEvent(ZII)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 132
    iget-object v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, p2}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->getMotionEvent(ZII)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return-void
.end method


# virtual methods
.method public startClicker(IIIJ)V
    .locals 1

    .line 109
    iget-boolean v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->running:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->running:Z

    .line 111
    invoke-virtual/range {p0 .. p5}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->startClickerInternal(IIIJ)V

    :cond_0
    return-void
.end method

.method public startClickerInternal(IIIJ)V
    .locals 9

    .line 116
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v8, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;-><init>(Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;IIIJ)V

    invoke-virtual {v0, v8, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
