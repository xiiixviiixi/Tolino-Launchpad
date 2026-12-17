.class Lde/telekom/epub/reader/ReaderOpeningActivity$1;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAcquire(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "EXTRA_ENGINE_ID"

    .line 83
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->verifyLcpIsNotSupported(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 84
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    new-instance v0, Lde/telekom/epub/reader/ReaderOpeningActivity$1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$1$1;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity$1;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showNoLcpSupportedDialog(Landroid/app/Activity;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_3

    .line 92
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isLcplOrLcpEpub(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 93
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->NOT_DEFINDED:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    .line 94
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 95
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->NOT_DEFINDED:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 97
    :cond_1
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/application/Globals$ReaderEngines;->fromEngineId(I)Lde/telekom/epub/application/Globals$ReaderEngines;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->activate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;)V

    .line 99
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->access$002(Lde/telekom/epub/reader/ReaderOpeningActivity;J)J

    .line 100
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v1, 0x14684c

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 107
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 108
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public onNotifyCustomer(Landroid/app/Dialog;)V
    .locals 1

    .line 114
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->access$102(Lde/telekom/epub/reader/ReaderOpeningActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 115
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    new-instance v0, Lde/telekom/epub/reader/ReaderOpeningActivity$1$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$1$2;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity$1;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
