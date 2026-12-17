.class Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$BackClickListener;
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
    name = "BackClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$BackClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$1;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$BackClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$BackClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->finish()V

    return-void
.end method
