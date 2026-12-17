.class final Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WrongUserDialogListener"
.end annotation


# instance fields
.field private final positive:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V
    .locals 1

    .line 529
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 530
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WrongUserDialogListener::WrongUserDialogListener"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->positive:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 537
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WrongUserDialogListener::onClick() is positive "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->positive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 540
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->positive:Z

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    .line 541
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Delete all data(content, images, metadata)!"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->showProgressDialog(ZZ)V

    .line 543
    new-instance p1, Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->registerHardware(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_0

    .line 545
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1500(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/utils/TolinoCookieManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/TolinoCookieManager;->removeAllCookies()V

    .line 546
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1600(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    .line 548
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 549
    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 550
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    :goto_0
    return-void
.end method
