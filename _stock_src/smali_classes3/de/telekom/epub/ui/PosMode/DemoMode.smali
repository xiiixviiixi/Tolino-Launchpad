.class public Lde/telekom/epub/ui/PosMode/DemoMode;
.super Ljava/lang/Object;
.source "DemoMode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/PosMode/DemoMode$DemoModeErrorListener;
    }
.end annotation


# instance fields
.field private slideShow:Lde/telekom/epub/ui/PosMode/ISlideShow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/PosMode/DemoMode$DemoModeErrorListener;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->getInstance(Landroid/content/Context;)Lde/telekom/epub/ui/PosMode/SlideShowLoader;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->getSlideShow()Lde/telekom/epub/ui/PosMode/ISlideShow;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/DemoMode;->slideShow:Lde/telekom/epub/ui/PosMode/ISlideShow;

    if-eqz p1, :cond_0

    .line 17
    invoke-interface {p1}, Lde/telekom/epub/ui/PosMode/ISlideShow;->getSlideCount()I

    move-result p1

    if-nez p1, :cond_1

    .line 18
    :cond_0
    invoke-interface {p2}, Lde/telekom/epub/ui/PosMode/DemoMode$DemoModeErrorListener;->onDemoError()V

    :cond_1
    return-void
.end method

.method public static activate()V
    .locals 2

    .line 27
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsPosModeActive(Z)V

    return-void
.end method

.method public static deactivate()V
    .locals 2

    .line 31
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsPosModeActive(Z)V

    return-void
.end method

.method public static isActive()Z
    .locals 1

    .line 23
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsPosModeActive()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public pause()V
    .locals 1

    .line 41
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/DemoMode;->slideShow:Lde/telekom/epub/ui/PosMode/ISlideShow;

    if-eqz v0, :cond_0

    .line 42
    invoke-interface {v0}, Lde/telekom/epub/ui/PosMode/ISlideShow;->onPauseSlideShow()V

    :cond_0
    return-void
.end method

.method public start(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)V
    .locals 1

    .line 35
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/DemoMode;->slideShow:Lde/telekom/epub/ui/PosMode/ISlideShow;

    if-eqz v0, :cond_0

    .line 36
    invoke-interface {v0, p1}, Lde/telekom/epub/ui/PosMode/ISlideShow;->play(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)Z

    :cond_0
    return-void
.end method
