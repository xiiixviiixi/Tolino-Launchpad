.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleOpen(JZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

.field final synthetic val$external:Z

.field final synthetic val$pkDeliverable:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;JZ)V
    .locals 0

    .line 610
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$pkDeliverable:J

    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$external:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/Boolean;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 615
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 616
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-wide v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$pkDeliverable:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_1

    .line 618
    :cond_1
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$external:Z

    if-eqz p1, :cond_2

    .line 619
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$pkDeliverable:J

    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivityFromExternal(JLandroid/content/Context;)V

    goto :goto_0

    .line 621
    :cond_2
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$pkDeliverable:J

    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    .line 623
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    :goto_1
    return-void
.end method

.method public done(Ljava/lang/Boolean;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 629
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    return-void
.end method

.method public failed(Ljava/lang/Exception;)V
    .locals 2

    .line 634
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$external:Z

    if-eqz p1, :cond_0

    .line 635
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$pkDeliverable:J

    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivityFromExternal(JLandroid/content/Context;)V

    goto :goto_0

    .line 637
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->val$pkDeliverable:J

    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    .line 639
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    return-void
.end method
