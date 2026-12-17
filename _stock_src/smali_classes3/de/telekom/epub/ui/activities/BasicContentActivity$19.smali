.class Lde/telekom/epub/ui/activities/BasicContentActivity$19;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->showNoResellerConfigDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 1774
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$19;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1778
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$19;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance p2, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$1002(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    .line 1779
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$19;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$1000(Lde/telekom/epub/ui/activities/BasicContentActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1780
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$19;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$1000(Lde/telekom/epub/ui/activities/BasicContentActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->executeClickAction()V

    :cond_0
    return-void
.end method
