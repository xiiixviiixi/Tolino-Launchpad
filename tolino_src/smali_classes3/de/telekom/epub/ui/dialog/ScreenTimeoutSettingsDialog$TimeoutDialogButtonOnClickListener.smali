.class Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;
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
    name = "TimeoutDialogButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$1;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 39
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$000(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/Button;

    move-result-object v0

    if-eq p1, v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$100(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$500(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$200(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I

    move-result p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 45
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$202(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    .line 46
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$600(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 47
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$600(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I

    move-result v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;->onTimeoutChanged(I)V

    .line 50
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->dismiss()V

    goto :goto_1

    .line 40
    :cond_2
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$200(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$300(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)V

    .line 41
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$200(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I

    .line 42
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->dismiss()V

    :cond_3
    :goto_1
    return-void
.end method
