.class Lde/telekom/epub/ui/activities/OpenReaderActivity$6;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$newShowEpub3WarningValue:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;I)V
    .locals 0

    .line 884
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$6;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$6;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput p3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$6;->val$newShowEpub3WarningValue:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 888
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$6;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    iget v2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$6;->val$newShowEpub3WarningValue:I

    invoke-static {v0, v1, v2}, Lde/telekom/epub/business/DataFacade;->updateDeliverableShowEpub3Warning(JI)Z

    return-void
.end method
