.class final Lde/telekom/epub/reader/ReaderOpeningActivity$3;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity;->shouldOpenWithLites(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$listener:Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3;->val$listener:Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p3, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAcquire(Landroid/content/Intent;)V
    .locals 2

    .line 208
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3;->val$listener:Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {p1, v0, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;->done(Ljava/lang/Boolean;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onNotifyCustomer(Landroid/app/Dialog;)V
    .locals 2

    .line 213
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3;->val$context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/ReaderOpeningActivity$3$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity$3$1;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity$3;Landroid/app/Dialog;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
