.class Lde/telekom/epub/ui/activities/OpenReaderActivity$5;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;->showExceptionDialog(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

.field final synthetic val$adobeAccountAction:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Ljava/lang/String;)V
    .locals 0

    .line 746
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$5;->val$adobeAccountAction:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 750
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 751
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const-class v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 752
    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$5;->val$adobeAccountAction:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 753
    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const/4 v0, 0x3

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
