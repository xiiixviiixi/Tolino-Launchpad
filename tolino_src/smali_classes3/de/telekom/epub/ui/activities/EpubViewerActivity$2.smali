.class Lde/telekom/epub/ui/activities/EpubViewerActivity$2;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 1409
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUnrecoverableError(Ljava/lang/Exception;)V
    .locals 2

    .line 1413
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/types/DocumentType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1415
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "RMSDK error for this pdf, no alternative renderer available, shutting down"

    .line 1417
    invoke-static {p1, v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1419
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->finish()V

    return-void
.end method
