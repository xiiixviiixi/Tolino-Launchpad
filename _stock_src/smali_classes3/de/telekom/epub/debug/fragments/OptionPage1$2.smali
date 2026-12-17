.class Lde/telekom/epub/debug/fragments/OptionPage1$2;
.super Ljava/lang/Object;
.source "OptionPage1.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage1;->initAdbSwitch(Landroid/view/ViewGroup;)V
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

    .line 89
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$2;->this$0:Lde/telekom/epub/debug/fragments/OptionPage1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 92
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 93
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage1$2;->this$0:Lde/telekom/epub/debug/fragments/OptionPage1;

    invoke-static {v0, p2}, Lde/telekom/epub/debug/fragments/OptionPage1;->access$000(Lde/telekom/epub/debug/fragments/OptionPage1;Landroid/content/Context;)Z

    move-result p2

    const-string v0, "adb_enabled"

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 94
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 95
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 97
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 98
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    :goto_0
    return-void
.end method
