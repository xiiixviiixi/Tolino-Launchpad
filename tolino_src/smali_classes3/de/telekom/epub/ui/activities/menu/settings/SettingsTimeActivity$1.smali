.class Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$1;
.super Ljava/lang/Object;
.source "SettingsTimeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->initTitle(Ljava/lang/String;)V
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

    .line 37
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 40
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->finish()V

    return-void
.end method
