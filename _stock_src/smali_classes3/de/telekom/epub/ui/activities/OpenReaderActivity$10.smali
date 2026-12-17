.class Lde/telekom/epub/ui/activities/OpenReaderActivity$10;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;->showEpub3WarningDialog(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$engine:Lde/telekom/epub/application/Globals$ReaderEngines;

.field final synthetic val$intent:Landroid/content/Intent;

.field final synthetic val$pkDeliverable:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;JLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;Landroid/content/Intent;)V
    .locals 0

    .line 1086
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->val$pkDeliverable:J

    iput-object p4, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->val$engine:Lde/telekom/epub/application/Globals$ReaderEngines;

    iput-object p6, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1090
    move-object p2, p1

    check-cast p2, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    if-eqz p2, :cond_1

    const v0, 0x7f0803e0

    .line 1093
    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    if-eqz p2, :cond_0

    .line 1094
    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1096
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$10$1;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$10;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1102
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1104
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1106
    :cond_1
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->val$engine:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->activate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;)V

    .line 1107
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->val$intent:Landroid/content/Intent;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 1108
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    return-void
.end method
