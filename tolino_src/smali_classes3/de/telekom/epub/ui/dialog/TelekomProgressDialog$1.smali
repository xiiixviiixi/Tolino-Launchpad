.class Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;
.super Ljava/lang/Object;
.source "TelekomProgressDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

.field final synthetic val$listener:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 221
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->dismiss()V

    .line 222
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    .line 223
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    const/4 v1, -0x2

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
