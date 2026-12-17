.class Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;
.super Ljava/lang/Object;
.source "DictionaryUpdatesAvailableDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CloseDialogButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$1;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$000(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 37
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$100(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V

    .line 40
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dismiss()V

    .line 41
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$200(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 42
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$200(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;->dialogIsDismissedByCanceled()V

    :cond_1
    return-void
.end method
