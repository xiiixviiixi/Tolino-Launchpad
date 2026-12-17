.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$2;
.super Ljava/lang/Object;
.source "SettingsPasswordActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->initCommonViews()V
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

    .line 270
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 274
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 275
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/KeyboardView;->getButtonOk()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
