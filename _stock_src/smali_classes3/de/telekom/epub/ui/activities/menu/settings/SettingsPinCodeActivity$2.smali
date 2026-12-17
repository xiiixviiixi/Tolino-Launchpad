.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;
.super Ljava/lang/Object;
.source "SettingsPinCodeActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 68
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x1

    const-string v1, "state"

    if-eqz p2, :cond_0

    .line 69
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 70
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 71
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object v2

    invoke-virtual {v2, p2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    const/4 p2, 0x0

    .line 72
    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 73
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 76
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 77
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object v2

    invoke-virtual {v2, p2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    const/4 p2, 0x3

    .line 78
    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 79
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_1
    :goto_0
    return-void
.end method
