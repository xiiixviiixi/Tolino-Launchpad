.class Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$2;
.super Ljava/lang/Object;
.source "SettingsTimeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 53
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    const-class v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
