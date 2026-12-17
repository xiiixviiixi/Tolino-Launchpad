.class Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;
.super Ljava/lang/Object;
.source "ScreenRefreshrateSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshrateDialogButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$1;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$000(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/Button;

    move-result-object v0

    if-eq p1, v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$100(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$500(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 72
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$200(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I

    move-result p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 73
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$202(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    .line 74
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$600(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 75
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$600(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I

    move-result v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;->onRefreshrateChanged(I)V

    .line 78
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->dismiss()V

    goto :goto_1

    .line 68
    :cond_2
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$200(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$300(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)V

    .line 69
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$200(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    .line 70
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->dismiss()V

    :cond_3
    :goto_1
    return-void
.end method
