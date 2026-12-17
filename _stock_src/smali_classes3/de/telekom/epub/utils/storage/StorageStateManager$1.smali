.class Lde/telekom/epub/utils/storage/StorageStateManager$1;
.super Landroid/content/BroadcastReceiver;
.source "StorageStateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/storage/StorageStateManager;->registerReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/utils/storage/StorageStateManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/utils/storage/StorageStateManager;)V
    .locals 0

    .line 384
    iput-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$1;->this$0:Lde/telekom/epub/utils/storage/StorageStateManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 388
    invoke-static {}, Lde/telekom/epub/utils/storage/StorageStateManager;->access$100()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 389
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " receiving LUN event "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "StorageStateManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.hardware.usb.action.USB_HOST_EJECT_LUN0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 392
    iget-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$1;->this$0:Lde/telekom/epub/utils/storage/StorageStateManager;

    invoke-static {p1}, Lde/telekom/epub/utils/storage/StorageStateManager;->access$300(Lde/telekom/epub/utils/storage/StorageStateManager;)V

    goto :goto_0

    .line 393
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.hardware.usb.action.USB_HOST_EJECT_LUN1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 394
    iget-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$1;->this$0:Lde/telekom/epub/utils/storage/StorageStateManager;

    invoke-static {p1}, Lde/telekom/epub/utils/storage/StorageStateManager;->access$400(Lde/telekom/epub/utils/storage/StorageStateManager;)V

    :cond_2
    :goto_0
    return-void
.end method
