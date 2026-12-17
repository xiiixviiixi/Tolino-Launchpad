.class Lde/telekom/epub/ui/activities/HomeActivity$6;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity;->initActivationAreaViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 858
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$6;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 861
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$6;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    new-instance v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$2702(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    .line 862
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$6;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$2700(Lde/telekom/epub/ui/activities/HomeActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 863
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$6;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$2700(Lde/telekom/epub/ui/activities/HomeActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->executeClickAction()V

    :cond_0
    return-void
.end method
