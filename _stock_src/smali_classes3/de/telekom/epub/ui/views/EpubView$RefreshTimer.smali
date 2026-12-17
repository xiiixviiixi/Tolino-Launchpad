.class Lde/telekom/epub/ui/views/EpubView$RefreshTimer;
.super Landroid/os/CountDownTimer;
.source "EpubView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/EpubView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshTimer"
.end annotation


# instance fields
.field private startPageLocation:Ljava/lang/String;

.field private startPageNumber:I

.field final synthetic this$0:Lde/telekom/epub/ui/views/EpubView;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/views/EpubView;I)V
    .locals 2

    .line 191
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/EpubView;

    int-to-long p1, p2

    const-wide/16 v0, 0x1388

    .line 192
    invoke-direct {p0, p1, p2, v0, v1}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 4

    .line 209
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setInFastTurnGestureRunning(Z)V

    .line 210
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setInFastTurnModeShouldStop(Z)V

    .line 211
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->access$002(Lde/telekom/epub/ui/views/EpubView;Z)Z

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/EpubView;->access$100(Lde/telekom/epub/ui/views/EpubView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 215
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/EpubView;->access$200(Lde/telekom/epub/ui/views/EpubView;)Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->startPageLocation:Ljava/lang/String;

    iget v3, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->startPageNumber:I

    invoke-interface {v0, v2, v3}, Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;->showNavigateBackButton(Ljava/lang/String;I)V

    .line 217
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    .line 218
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 220
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

.method public setStartPageLocation(Ljava/lang/String;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->startPageLocation:Ljava/lang/String;

    return-void
.end method

.method public setStartPageNumber(I)V
    .locals 0

    .line 200
    iput p1, p0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->startPageNumber:I

    return-void
.end method
