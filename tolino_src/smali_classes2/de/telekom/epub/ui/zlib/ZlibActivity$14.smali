.class Lde/telekom/epub/ui/zlib/ZlibActivity$14;
.super Landroid/content/BroadcastReceiver;
.source "ZlibActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;->registerStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 2

    .line 574
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$14;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 577
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$14;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2600(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 578
    return-void
.end method
