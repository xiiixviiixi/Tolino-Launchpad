.class Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$3;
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

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 60
    new-instance p1, Lde/telekom/epub/ui/dialog/TimeDateDialog;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-direct {p1, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
