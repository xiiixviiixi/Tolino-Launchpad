.class Lde/telekom/epub/ui/activities/NativeReaderView$1;
.super Landroid/content/BroadcastReceiver;
.source "NativeReaderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeReaderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderView;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView$1;->this$0:Lde/telekom/epub/ui/activities/NativeReaderView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 54
    if-nez p2, :cond_3

    return-void

    .line 55
    :cond_3
    const-string p1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 56
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView$1;->this$0:Lde/telekom/epub/ui/activities/NativeReaderView;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderView;->setBatteryIntent(Landroid/content/Intent;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderView;->access$000(Lde/telekom/epub/ui/activities/NativeReaderView;Landroid/content/Intent;)V

    .line 58
    :cond_14
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderView$1;->this$0:Lde/telekom/epub/ui/activities/NativeReaderView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/NativeReaderView;->invalidate()V

    .line 59
    return-void
.end method
