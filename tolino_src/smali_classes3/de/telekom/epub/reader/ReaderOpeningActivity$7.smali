.class Lde/telekom/epub/reader/ReaderOpeningActivity$7;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity;->startReader(JLandroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$finishCurrentActivity:Z

.field final synthetic val$pkDeliverable:J


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;JLandroid/app/Activity;Z)V
    .locals 0

    .line 294
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    iput-wide p2, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$pkDeliverable:J

    iput-object p4, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$activity:Landroid/app/Activity;

    iput-boolean p5, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$finishCurrentActivity:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/Boolean;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 299
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 300
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    iget-wide v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$pkDeliverable:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 302
    :cond_1
    iget-wide v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$pkDeliverable:J

    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$activity:Landroid/app/Activity;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    .line 303
    iget-boolean p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$finishCurrentActivity:Z

    if-eqz p1, :cond_2

    .line 304
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method

.method public done(Ljava/lang/Boolean;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 311
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p1

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$activity:Landroid/app/Activity;

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    .line 312
    iget-boolean p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$finishCurrentActivity:Z

    if-eqz p1, :cond_0

    .line 313
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method public failed(Ljava/lang/Exception;)V
    .locals 2

    .line 319
    iget-wide v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$pkDeliverable:J

    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$activity:Landroid/app/Activity;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    .line 320
    iget-boolean p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$finishCurrentActivity:Z

    if-eqz p1, :cond_0

    .line 321
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
