.class Lde/telekom/epub/debug/fragments/OptionPage1$4;
.super Ljava/lang/Object;
.source "OptionPage1.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage1;->initHomeScreenDebugTextSwitch(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage1;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$4;->this$0:Lde/telekom/epub/debug/fragments/OptionPage1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 135
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 136
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setHomeScreenDebugStringEnabled(Z)V

    return-void
.end method
