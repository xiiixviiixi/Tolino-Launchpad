.class Lde/telekom/epub/ui/activities/UpdateActivity$4;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/UpdateActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V
    .locals 0

    .line 478
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 482
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/UsbUtils;->checkBatteryBeforeUpdate(Lde/telekom/epub/ui/activities/UpdateActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 483
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    new-instance v4, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity$4;)V

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/UpdateActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    :cond_0
    return-void
.end method
