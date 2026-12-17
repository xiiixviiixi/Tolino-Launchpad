.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;
.super Ljava/lang/Object;
.source "DeviceManagementActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuBackButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V
    .locals 0

    .line 371
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 375
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$300(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 376
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->setResult(I)V

    goto :goto_0

    .line 378
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->setResult(I)V

    .line 380
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$600(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 381
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->finish()V

    return-void
.end method
