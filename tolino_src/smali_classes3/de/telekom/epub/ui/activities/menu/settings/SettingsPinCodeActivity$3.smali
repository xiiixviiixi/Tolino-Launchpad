.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$3;
.super Ljava/lang/Object;
.source "SettingsPinCodeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 91
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 94
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->lockPatternUtilCls_isLockPasswordEnabled(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "state"

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 97
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 99
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 101
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
