.class Lde/telekom/epub/rotation/SensorOrientationManager$1;
.super Ljava/lang/Object;
.source "SensorOrientationManager.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/rotation/SensorOrientationManager;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/rotation/SensorOrientationManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/rotation/SensorOrientationManager;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$000(Lde/telekom/epub/rotation/SensorOrientationManager;Landroid/hardware/SensorEvent;)I

    move-result p1

    .line 51
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$100(Lde/telekom/epub/rotation/SensorOrientationManager;)I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$200(Lde/telekom/epub/rotation/SensorOrientationManager;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$300(Lde/telekom/epub/rotation/SensorOrientationManager;)I

    move-result v0

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$400(Lde/telekom/epub/rotation/SensorOrientationManager;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-void

    .line 54
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$400(Lde/telekom/epub/rotation/SensorOrientationManager;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$200(Lde/telekom/epub/rotation/SensorOrientationManager;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$500(Lde/telekom/epub/rotation/SensorOrientationManager;I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 55
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$600(Lde/telekom/epub/rotation/SensorOrientationManager;)Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;

    move-result-object v0

    invoke-interface {v0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;->handleCalculatedOrientation(I)V

    goto :goto_0

    .line 56
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$200(Lde/telekom/epub/rotation/SensorOrientationManager;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$400(Lde/telekom/epub/rotation/SensorOrientationManager;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 57
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager$1;->this$0:Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->access$600(Lde/telekom/epub/rotation/SensorOrientationManager;)Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;

    move-result-object v0

    invoke-interface {v0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;->handleCalculatedOrientation(I)V

    :cond_4
    :goto_0
    return-void
.end method
