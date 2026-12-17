.class final Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "USBNewReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 405
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 405
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 11

    .line 409
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x7f060113

    const/16 v2, 0x30

    if-eqz v0, :cond_0

    .line 411
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x1388

    const/4 v10, 0x0

    const-string v6, "USB Device is attached"

    invoke-static/range {v3 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialogIconOnlySubmessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    if-eqz p2, :cond_1

    .line 413
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x7f0e02f8

    .line 414
    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    .line 416
    invoke-virtual {p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 417
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 418
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 419
    invoke-virtual {p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    goto :goto_0

    .line 421
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 423
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x1388

    const/4 v10, 0x0

    const-string v6, "USB Device is detached"

    invoke-static/range {v3 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialogIconOnlySubmessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    if-eqz p2, :cond_1

    .line 425
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 429
    invoke-virtual {p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 430
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 431
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 432
    invoke-virtual {p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    :cond_1
    :goto_0
    return-void
.end method
