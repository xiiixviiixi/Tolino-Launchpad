.class Lde/telekom/epub/ui/activities/BasicViewerActivity$23;
.super Landroid/content/BroadcastReceiver;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerTap2FlipReceiver()V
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

    .line 2803
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const/4 p1, 0x0

    new-array v0, p1, [Ljava/lang/Object;

    const-string v1, "pageturn by tap"

    .line 2807
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2808
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "de.telekom.epub.action.PAGETURN_FORWARD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2809
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onTriggeredPageTurn(Z)V

    goto :goto_0

    .line 2810
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "de.telekom.epub.action.PAGETURN_BACKWARD"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 2811
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onTriggeredPageTurn(Z)V

    :cond_1
    :goto_0
    return-void
.end method
