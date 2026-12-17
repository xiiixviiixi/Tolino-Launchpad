.class Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$1;
.super Ljava/lang/Object;
.source "TelekomDeletion2AlertDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setCancelListener()V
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

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$1;->this$0:Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 51
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$1;->this$0:Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->dismiss()V

    return-void
.end method
