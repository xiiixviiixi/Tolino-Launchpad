.class Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;
.super Ljava/lang/Object;
.source "ScreenTimeoutSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TimeoutMenuButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$1;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    sget v1, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->TIMEOUT_LEVEL_5:I

    invoke-static {v0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$700(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 61
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    const v0, 0x493e0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    goto :goto_0

    .line 62
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$800(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 63
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    const v0, 0xdbba0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    goto :goto_0

    .line 64
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$900(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 65
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    const v0, 0x1b7740

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    goto :goto_0

    .line 66
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$1000(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 67
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    const v0, 0x36ee80

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    goto :goto_0

    .line 68
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$1100(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 69
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    sget v0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->TIMEOUT_LEVEL_5:I

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    .line 71
    :cond_4
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$300(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)V

    return-void
.end method
