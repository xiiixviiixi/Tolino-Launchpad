.class Lde/telekom/epub/ui/activities/BaseActivity$6;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity;->showNoResellerConfigurationLoadedDialog(Landroid/content/DialogInterface$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 1469
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$6;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1473
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1474
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$6;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->enableHomeButton()V

    .line 1475
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resetResellerConfig()V

    return-void
.end method
