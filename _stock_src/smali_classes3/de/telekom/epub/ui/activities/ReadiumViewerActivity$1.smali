.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initLightGesture()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 341
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v0

    div-int/lit8 v0, v0, 0x14

    int-to-float v0, v0

    const/4 v1, 0x0

    const-wide v2, 0x3fe570a3d70a3d71L    # 0.67

    const-wide v4, 0x3fd5c28f5c28f5c3L    # 0.34

    const/4 v6, 0x1

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v7, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v9, p1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v4

    cmpl-double p1, v7, v9

    if-lez p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v7, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v9, p1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v2

    cmpg-double p1, v7, v9

    if-gez p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    .line 342
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean v6, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasStartpointForLight:Z

    .line 343
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean v1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasHandled:Z

    .line 344
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->timestamp:J

    return v6

    .line 346
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v7, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v9, p1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v4

    cmpl-double p1, v7, v9

    if-lez p1, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v7, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v9, p1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v2

    cmpg-double p1, v7, v9

    if-gez p1, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasStartpointForLight:Z

    if-eqz p1, :cond_2

    .line 347
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-wide v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->timestamp:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x190

    cmp-long v2, p1, v0

    if-lez v2, :cond_1

    .line 348
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean v6, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasHandled:Z

    .line 349
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showInBookLightDialog()V

    :cond_1
    return v6

    .line 352
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v7, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v9, p1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v4

    cmpl-double p1, v7, v9

    if-lez p1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v7, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v9, p1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v2

    cmpg-double p1, v7, v9

    if-gez p1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v6, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasStartpointForLight:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasHandled:Z

    if-nez p1, :cond_3

    .line 353
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean v6, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasHandled:Z

    .line 354
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showInBookLightDialog()V

    return v6

    .line 356
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v0

    div-int/lit8 v0, v0, 0x14

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v7, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v9, p1

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v4

    cmpl-double p1, v7, v9

    if-lez p1, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v4, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v7, p1

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v2

    cmpg-double p1, v4, v7

    if-gez p1, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v6, :cond_4

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasStartpointForLight:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasHandled:Z

    if-nez p1, :cond_4

    .line 357
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean v6, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasHandled:Z

    .line 358
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->toggleLightState(Landroid/content/Context;)Z

    move-result p2

    invoke-virtual {p1, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showLightToggleDialog(Landroid/content/Context;Z)V

    return v6

    .line 362
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean v1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasStartpointForLight:Z

    return v1
.end method
