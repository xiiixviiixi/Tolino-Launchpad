.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;
.super Ljava/lang/Object;
.source "SettingsPasswordActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->initHeaderViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 245
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->finish()V

    return-void
.end method
