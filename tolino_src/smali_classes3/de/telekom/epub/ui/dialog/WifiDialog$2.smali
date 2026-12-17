.class Lde/telekom/epub/ui/dialog/WifiDialog$2;
.super Ljava/lang/Object;
.source "WifiDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

.field final synthetic val$listener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$whichButton:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0

    .line 617
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$2;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/WifiDialog$2;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    iput p3, p0, Lde/telekom/epub/ui/dialog/WifiDialog$2;->val$whichButton:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 621
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$2;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    .line 622
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog$2;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    iget v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$2;->val$whichButton:I

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
