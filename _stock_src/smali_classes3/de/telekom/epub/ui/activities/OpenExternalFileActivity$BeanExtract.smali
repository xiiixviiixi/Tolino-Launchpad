.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BeanExtract"
.end annotation


# instance fields
.field public coverURL:Ljava/lang/String;

.field public deliverableId:Ljava/lang/String;

.field public downloadURL:Ljava/lang/String;

.field public pkDeliverableHidden:J

.field public purchaseURL:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

.field public updateHiddenDeliverableOnly:Z


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 74
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 70
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->updateHiddenDeliverableOnly:Z

    const-wide/16 v0, -0x1

    .line 71
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->pkDeliverableHidden:J

    .line 75
    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->downloadURL:Ljava/lang/String;

    .line 76
    iput-object p3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->coverURL:Ljava/lang/String;

    .line 77
    iput-object p4, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->purchaseURL:Ljava/lang/String;

    .line 78
    iput-object p5, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->deliverableId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public isValide()Z
    .locals 2

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->downloadURL:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->coverURL:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->purchaseURL:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->deliverableId:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
