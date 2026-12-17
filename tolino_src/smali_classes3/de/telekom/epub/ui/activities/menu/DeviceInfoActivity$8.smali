.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$8;
.super Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;
.source "DeviceInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 730
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$8;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 733
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    .line 734
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$8;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    return-void
.end method
