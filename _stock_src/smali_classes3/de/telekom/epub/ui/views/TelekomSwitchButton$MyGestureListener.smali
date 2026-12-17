.class Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "TelekomSwitchButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/TelekomSwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private touchAlreadyInterpreted:Z


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/views/TelekomSwitchButton;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->this$0:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    const/4 p1, 0x0

    .line 33
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->touchAlreadyInterpreted:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/views/TelekomSwitchButton;Lde/telekom/epub/ui/views/TelekomSwitchButton$1;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;-><init>(Lde/telekom/epub/ui/views/TelekomSwitchButton;)V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    .line 37
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->touchAlreadyInterpreted:Z

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1

    .line 44
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 45
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    float-to-int p2, p2

    sub-int/2addr p1, p2

    .line 47
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p2

    sget p3, Lde/telekom/epub/ui/views/TelekomSwitchButton;->MIN_FLING_DISTANCE_PIXEL_SWITCH:I

    if-le p2, p3, :cond_3

    const/4 p2, 0x0

    const/4 p3, 0x1

    if-gez p1, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    .line 49
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->this$0:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->isChecked()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p4, :cond_1

    .line 51
    iput-boolean p3, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->touchAlreadyInterpreted:Z

    .line 52
    iget-object p2, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->this$0:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 53
    sget-boolean p2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p2, :cond_4

    .line 54
    invoke-static {}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->access$000()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " switched on by swipe "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_4

    if-nez p4, :cond_4

    .line 57
    iput-boolean p3, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->touchAlreadyInterpreted:Z

    .line 58
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_2

    .line 59
    invoke-static {}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->access$000()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " switched off by swipe "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->this$0:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    goto :goto_1

    .line 64
    :cond_3
    invoke-static {}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "swipe gesture too short"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :cond_4
    :goto_1
    iget-boolean p1, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->touchAlreadyInterpreted:Z

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->touchAlreadyInterpreted:Z

    if-eqz v0, :cond_1

    .line 86
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 87
    invoke-static {}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, " ignore singleTapUpConfirmed due to recognized swipe "

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 91
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->this$0:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->performClick()Z

    .line 92
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 71
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/TelekomSwitchButton$MyGestureListener;->touchAlreadyInterpreted:Z

    if-eqz v0, :cond_1

    .line 72
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 73
    invoke-static {}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, " ignore singleTapUp due to recognized swipe "

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 77
    :cond_1
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_2

    .line 78
    invoke-static {}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, " execute singleTapUp"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :cond_2
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapUp(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
