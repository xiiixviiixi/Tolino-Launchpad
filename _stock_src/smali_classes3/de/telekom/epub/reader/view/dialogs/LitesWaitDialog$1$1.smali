.class Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1$1;
.super Ljava/lang/Object;
.source "LitesWaitDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1$1;->this$1:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 65
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 66
    iget-object p1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1$1;->this$1:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;

    iget-object p1, p1, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;->this$0:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-static {p1}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->access$300(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)V

    return-void
.end method
