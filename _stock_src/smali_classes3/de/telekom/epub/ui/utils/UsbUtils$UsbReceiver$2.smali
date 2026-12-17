.class Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$2;
.super Ljava/lang/Object;
.source "UsbUtils.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$2;->this$0:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x1

    .line 252
    invoke-static {p2}, Lde/telekom/epub/ui/utils/UsbUtils;->access$202(Z)Z

    .line 253
    iget-object p2, p0, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$2;->this$0:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    invoke-static {p2}, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->access$300(Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$2;->this$0:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    invoke-static {p2}, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->access$300(Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_0

    .line 254
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_0
    return-void
.end method
