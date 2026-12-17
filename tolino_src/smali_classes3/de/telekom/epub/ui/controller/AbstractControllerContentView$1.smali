.class Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;
.super Ljava/lang/Object;
.source "AbstractControllerContentView.java"

# interfaces
.implements Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/controller/AbstractControllerContentView;->openContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/controller/AbstractControllerContentView;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/controller/AbstractControllerContentView;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->this$0:Lde/telekom/epub/ui/controller/AbstractControllerContentView;

    iput-object p2, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/Boolean;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 201
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 202
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->this$0:Lde/telekom/epub/ui/controller/AbstractControllerContentView;

    iget-object p1, p1, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 204
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->this$0:Lde/telekom/epub/ui/controller/AbstractControllerContentView;

    iget-object p1, p1, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :goto_0
    return-void
.end method

.method public done(Ljava/lang/Boolean;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 210
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->this$0:Lde/telekom/epub/ui/controller/AbstractControllerContentView;

    iget-object p1, p1, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public failed(Ljava/lang/Exception;)V
    .locals 1

    .line 215
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->this$0:Lde/telekom/epub/ui/controller/AbstractControllerContentView;

    iget-object p1, p1, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
