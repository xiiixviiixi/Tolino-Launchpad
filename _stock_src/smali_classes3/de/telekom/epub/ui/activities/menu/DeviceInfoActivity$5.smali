.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 529
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 532
    new-instance p2, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p2, v0, v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    .line 533
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getSupportedCyphers()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Supported cyphers"

    .line 534
    invoke-virtual {p2, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 535
    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Ljava/lang/String;)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 536
    invoke-virtual {p2, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessageFontSize(F)V

    .line 537
    invoke-virtual {p2, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    .line 538
    invoke-virtual {p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    .line 539
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 540
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    const-string p1, "InfoDialog"

    const-string v1, "--------------- Supported cyphers: -----------------"

    .line 541
    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, ","

    .line 542
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 543
    :goto_0
    array-length v1, v0

    if-ge v2, v1, :cond_0

    .line 544
    aget-object v1, v0, v2

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "----------------------------------------------------"

    .line 546
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    .line 547
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    const v1, 0x7f0e01af

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5$1;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;)V

    invoke-virtual {p2, p1, v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
