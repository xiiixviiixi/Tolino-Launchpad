.class Lde/telekom/epub/debug/fragments/OptionPage3$7;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3;->initEndlessReadingMode(Landroid/view/ViewGroup;)V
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

    .line 228
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$7;->this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 231
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsEndlessReadModeEnabled()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 232
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 233
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsEndlessReadModeEnabled(Z)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 235
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 236
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsEndlessReadModeEnabled(Z)V

    :goto_0
    return-void
.end method
