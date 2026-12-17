.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;
.super Ljava/lang/Object;
.source "SettingsPasswordActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClearTextCheckboxListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 54
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    const/16 p2, 0x90

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 55
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 57
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    const/16 p2, 0x81

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 58
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 60
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    .line 61
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method
