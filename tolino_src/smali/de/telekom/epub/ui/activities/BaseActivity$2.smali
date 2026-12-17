.class final Lde/telekom/epub/ui/activities/BaseActivity$2;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity;->portraitRotationListener(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 1083
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleCalculatedOrientation(I)V
    .locals 3

    .line 1086
    new-instance v0, Lde/telekom/epub/rotation/OrientationChangeUiHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2;->val$activity:Landroid/app/Activity;

    new-instance v2, Lde/telekom/epub/ui/activities/BaseActivity$2$1;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$2$1;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$2;I)V

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/rotation/OrientationChangeUiHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;)V

    .line 1119
    invoke-virtual {v0}, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->handle()V

    return-void
.end method
