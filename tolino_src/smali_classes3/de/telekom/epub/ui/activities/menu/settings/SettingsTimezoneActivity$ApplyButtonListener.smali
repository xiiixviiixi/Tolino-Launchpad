.class Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;
.super Ljava/lang/Object;
.source "SettingsTimezoneActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ApplyButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$1;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 34
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    const-string v0, "alarm"

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    .line 35
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mSelectedTimeZone:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlarmManager;->setTimeZone(Ljava/lang/String;)V

    .line 36
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->finish()V

    return-void
.end method
