.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;
.super Ljava/lang/Object;
.source "DeviceManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScreenController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V
    .locals 0

    .line 320
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V
    .locals 0

    .line 320
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V

    return-void
.end method


# virtual methods
.method public toogleNativeHeader(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 332
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 333
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ScreenController - toogleNativeHeader: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$1;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;Z)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public toogleProgressDialog(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 354
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 355
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ScreenController - toogleProgressDialog: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;Z)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
