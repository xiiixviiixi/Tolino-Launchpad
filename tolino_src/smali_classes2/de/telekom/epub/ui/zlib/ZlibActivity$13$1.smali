.class Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/zlib/ZlibClient$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity$13;)V
    .registers 2

    .line 495
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(IJ)V
    .registers 4

    .line 498
    iget-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object p2, p2, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->handler:Landroid/os/Handler;
    invoke-static {p2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance p3, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;

    invoke-direct {p3, p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;I)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 515
    return-void
.end method
