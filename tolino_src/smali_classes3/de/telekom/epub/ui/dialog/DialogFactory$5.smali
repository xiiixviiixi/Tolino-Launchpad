.class final Lde/telekom/epub/ui/dialog/DialogFactory$5;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DialogFactory;->createDeviceResetDialog(Lde/telekom/epub/ui/activities/BaseActivity;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 558
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$5;->val$activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 562
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const/4 p1, 0x0

    .line 564
    invoke-static {p1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 567
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    const-string p2, "sh"

    const-string v0, "-c"

    const-string v1, "rm -f /sdcard/notes.txt; rm -rf /sdcard/.tolino/screenshots; rm -rf /data/data/de.telekom.epub; reboot"

    filled-new-array {p2, v0, v1}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    .line 568
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 570
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$5;->val$activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const-string p2, "power"

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 573
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 582
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 583
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.FACTORY_RESET"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android"

    .line 584
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 585
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v0, "reason"

    const-string v1, "MasterClearConfirm"

    .line 586
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.WIPE_EXTERNAL_STORAGE"

    .line 587
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "com.android.internal.intent.extra.WIPE_ESIMS"

    const/4 v0, 0x1

    .line 588
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "shutdown"

    .line 589
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 590
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$5;->val$activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 592
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$5;->val$activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.MASTER_CLEAR"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 594
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$5;->val$activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance p2, Lde/telekom/epub/ui/dialog/DialogFactory$5$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$5$1;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$5;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    :goto_1
    return-void
.end method
