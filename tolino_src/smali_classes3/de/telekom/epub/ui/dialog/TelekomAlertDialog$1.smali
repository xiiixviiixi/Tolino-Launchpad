.class Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;
.super Ljava/lang/Object;
.source "TelekomAlertDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

.field final synthetic val$listener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$whichButton:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0

    .line 184
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    iput p3, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;->val$whichButton:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 188
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iget v1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;->val$whichButton:I

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    return-void
.end method
