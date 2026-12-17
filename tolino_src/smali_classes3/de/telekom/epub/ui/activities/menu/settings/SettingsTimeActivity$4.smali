.class Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;
.super Ljava/lang/Object;
.source "SettingsTimeActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

.field final synthetic val$setManualTimeButton:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;Landroid/widget/Button;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;->val$setManualTimeButton:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 74
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v0, "auto_time"

    const/16 v1, 0x11

    if-lt p1, v1, :cond_0

    .line 75
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0

    .line 77
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 80
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsAutoTime(Z)V

    .line 81
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;->val$setManualTimeButton:Landroid/widget/Button;

    xor-int/lit8 v0, p2, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    if-eqz p2, :cond_1

    .line 83
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;)V

    goto :goto_1

    .line 85
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsServerTimeRequested(Z)V

    .line 87
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastReaderOpenAttempt(J)V

    return-void
.end method
