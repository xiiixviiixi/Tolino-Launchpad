.class Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LeavePinchZoomModeTask"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)V
    .locals 0

    .line 417
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 417
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 421
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->disableMandatoryMode()V

    .line 422
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/FontScalingView;->isShown()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 423
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/FontScalingView;->setVisibility(I)V

    .line 424
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 426
    invoke-static {v2}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    goto :goto_0

    .line 428
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    sget-object v3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v3, v3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {v0, v1, v3}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 432
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->startSuspend(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 433
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1202(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 434
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1302(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 435
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$902(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    return-void
.end method
