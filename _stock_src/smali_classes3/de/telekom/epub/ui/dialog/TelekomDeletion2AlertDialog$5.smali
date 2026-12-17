.class Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$5;
.super Ljava/lang/Object;
.source "TelekomDeletion2AlertDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setLocalAndCloud()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$5;->this$0:Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 116
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$5;->this$0:Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->access$000(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$5;->this$0:Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    const/16 v1, 0xb

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    return-void
.end method
