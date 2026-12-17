.class Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;
.super Ljava/lang/Object;
.source "ScreenRefreshReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/epd/ScreenRefreshReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RefreshPerformer"
.end annotation


# instance fields
.field private areaToRefresh:Landroid/graphics/Rect;

.field private regionalRefresh:Z

.field private viewToRefresh:Landroid/view/View;

.field private waveformMode:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/epd/ScreenRefreshReceiver$1;)V
    .locals 0

    .line 160
    invoke-direct {p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;)V
    .locals 0

    .line 160
    invoke-direct {p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->resetValues()V

    return-void
.end method

.method private resetValues()V
    .locals 1

    .line 169
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    iput v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->waveformMode:I

    const/4 v0, 0x0

    .line 170
    iput-boolean v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->regionalRefresh:Z

    const/4 v0, 0x0

    .line 171
    iput-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->areaToRefresh:Landroid/graphics/Rect;

    .line 172
    iput-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->viewToRefresh:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 191
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->viewToRefresh:Landroid/view/View;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Would have skipped refresh because view was null, doing fullRefresh instead!"

    .line 192
    invoke-static {v1, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 193
    invoke-static {v2}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    return-void

    .line 198
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 199
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->viewToRefresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->viewToRefresh:Landroid/view/View;

    .line 200
    iput-boolean v1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->regionalRefresh:Z

    .line 203
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->regionalRefresh:Z

    if-eqz v0, :cond_2

    new-array v0, v2, [Ljava/lang/Object;

    .line 205
    iget v3, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->waveformMode:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v1, "Performing regional refresh with waveform mode: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 206
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->viewToRefresh:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->areaToRefresh:Landroid/graphics/Rect;

    iget v3, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->waveformMode:I

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;Landroid/graphics/Rect;ZI)V

    goto :goto_0

    :cond_2
    new-array v0, v2, [Ljava/lang/Object;

    .line 208
    iget v3, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->waveformMode:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v1, "Performing refresh with specific waveform mode: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 209
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->viewToRefresh:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->waveformMode:I

    invoke-static {v0, v2, v1}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    :goto_0
    return-void
.end method

.method setRectForRegionalRefresh(Landroid/graphics/Rect;)V
    .locals 1

    const/4 v0, 0x1

    .line 184
    iput-boolean v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->regionalRefresh:Z

    .line 185
    iput-object p1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->areaToRefresh:Landroid/graphics/Rect;

    return-void
.end method

.method setViewToRefresh(Landroid/view/View;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->viewToRefresh:Landroid/view/View;

    return-void
.end method

.method setWaveformMode(I)V
    .locals 0

    .line 180
    iput p1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->waveformMode:I

    return-void
.end method
