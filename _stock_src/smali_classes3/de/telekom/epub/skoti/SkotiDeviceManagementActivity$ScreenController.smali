.class Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;
.super Ljava/lang/Object;
.source "SkotiDeviceManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScreenController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$1;)V
    .locals 0

    .line 213
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$toogleNativeHeader$0$SkotiDeviceManagementActivity$ScreenController(Z)V
    .locals 1

    .line 226
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;

    invoke-static {v0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->access$100(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public toogleNativeHeader(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 224
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 225
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "ScreenController - toogleNativeHeader: %b"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 226
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$ScreenController$ikHcHwwnOi5JxPUcCUqp_mD0ELU;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$ScreenController$ikHcHwwnOi5JxPUcCUqp_mD0ELU;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;Z)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
