.class Lde/telekom/epub/ui/dialog/TelekomAlertDialog$3;
.super Ljava/lang/Object;
.source "TelekomAlertDialog.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageVisibilitySwitchable(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;)V
    .locals 0

    .line 413
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$3;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 417
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$3;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->access$000(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$3;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->access$000(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 p1, 0x1

    return p1
.end method
