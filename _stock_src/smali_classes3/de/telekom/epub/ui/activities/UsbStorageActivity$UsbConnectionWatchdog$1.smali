.class Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;
.super Ljava/lang/Object;
.source "UsbStorageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;->this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;->this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->access$200(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)V

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;->this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->access$300(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;->this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->access$500(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog$1;->this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->access$400(Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
