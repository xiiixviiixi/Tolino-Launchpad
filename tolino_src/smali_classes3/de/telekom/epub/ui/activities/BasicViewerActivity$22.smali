.class Lde/telekom/epub/ui/activities/BasicViewerActivity$22;
.super Landroid/content/BroadcastReceiver;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerPagingButtonDeactivateTouchListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 2785
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 2788
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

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
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->touchEnabled:Z

    if-eq p2, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->touchEnabled:Z

    .line 2789
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 2790
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2792
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 2794
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-boolean p2, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->touchEnabled:Z

    if-eqz p2, :cond_3

    const p2, 0x7f0e01bb

    goto :goto_2

    :cond_3
    const p2, 0x7f0e01b8

    :goto_2
    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
