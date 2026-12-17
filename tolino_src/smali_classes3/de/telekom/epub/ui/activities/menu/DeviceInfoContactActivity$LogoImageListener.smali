.class Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;
.super Ljava/lang/Object;
.source "DeviceInfoContactActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LogoImageListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$1;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 34
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 35
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 48
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$2;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 24
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method
