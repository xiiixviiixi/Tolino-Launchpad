.class Lde/telekom/epub/reader/ReaderActivity$6;
.super Landroid/content/BroadcastReceiver;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$6;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 225
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$6;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "TOGGLE_TOUCH_REQUESTED"

    if-ne p2, v2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderActivity$6;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v2}, Lde/telekom/epub/reader/ReaderActivity;->access$200(Lde/telekom/epub/reader/ReaderActivity;)Z

    move-result v2

    if-eq p2, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-static {p1, v0}, Lde/telekom/epub/reader/ReaderActivity;->access$202(Lde/telekom/epub/reader/ReaderActivity;Z)Z

    .line 226
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 227
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$6;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderActivity;->getContentView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 228
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$6;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderActivity;->access$200(Lde/telekom/epub/reader/ReaderActivity;)Z

    move-result p2

    if-eqz p2, :cond_2

    const p2, 0x7f0e01bb

    goto :goto_2

    :cond_2
    const p2, 0x7f0e01b8

    :goto_2
    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
