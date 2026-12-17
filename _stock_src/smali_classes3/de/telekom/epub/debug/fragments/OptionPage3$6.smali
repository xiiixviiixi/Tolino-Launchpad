.class Lde/telekom/epub/debug/fragments/OptionPage3$6;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3;->initClickBotSwitch(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage3;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage3;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$6;->this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 214
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isClickBotDialogEnabled()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 215
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 216
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setClickBotDialogEnabled(Z)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 218
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 219
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setClickBotDialogEnabled(Z)V

    :goto_0
    return-void
.end method
