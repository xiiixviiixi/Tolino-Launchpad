.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LeavePinchZoomModeTask"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 3074
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V
    .locals 0

    .line 3074
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3078
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->disableMandatoryMode()V

    .line 3079
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/FontScalingView;->isShown()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 3080
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/FontScalingView;->setVisibility(I)V

    .line 3081
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/view/View;

    move-result-object v0

    sget-object v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v2, v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {v0, v1, v2}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 3084
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->startSuspend(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 3086
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3002(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 3087
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4002(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 3088
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    return-void
.end method
