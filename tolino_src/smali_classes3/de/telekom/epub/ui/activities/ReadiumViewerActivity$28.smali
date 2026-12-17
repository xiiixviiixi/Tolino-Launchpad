.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLcpLoanTimeUpdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 2845
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2849
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getEpubLcpLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getLicenseExpireDateAsLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 2850
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 2851
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanExpirationDate(J)V

    .line 2852
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/ContentValues;

    move-result-object v0

    .line 2853
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->writeDeliverable(Landroid/content/ContentValues;)J

    .line 2854
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2859
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 2857
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
