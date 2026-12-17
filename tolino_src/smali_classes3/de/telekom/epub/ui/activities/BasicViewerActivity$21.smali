.class Lde/telekom/epub/ui/activities/BasicViewerActivity$21;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->initSensorManager()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 2740
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleCalculatedOrientation(I)V
    .locals 3

    .line 2743
    new-instance v0, Lde/telekom/epub/rotation/OrientationChangeUiHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$21;I)V

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/rotation/OrientationChangeUiHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;)V

    .line 2766
    invoke-virtual {v0}, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->handle()V

    return-void
.end method
