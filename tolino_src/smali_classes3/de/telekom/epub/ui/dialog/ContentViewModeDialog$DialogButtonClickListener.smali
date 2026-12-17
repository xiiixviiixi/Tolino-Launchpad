.class Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;
.super Ljava/lang/Object;
.source "ContentViewModeDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/ContentViewModeDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DialogButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;-><init>(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$000(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$100(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 67
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$000(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$200(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$300(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    .line 68
    invoke-static {v2}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$400(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Z

    move-result v2

    .line 67
    invoke-interface {p1, v0, v1, v2}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;->changeContentViewMode(Lde/telekom/epub/utils/OrderBy;IZ)V

    .line 71
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->dismiss()V

    return-void
.end method
