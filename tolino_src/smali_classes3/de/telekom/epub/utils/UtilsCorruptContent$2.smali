.class final Lde/telekom/epub/utils/UtilsCorruptContent$2;
.super Ljava/lang/Object;
.source "UtilsCorruptContent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/UtilsCorruptContent;->setLastOpenedDeliverableAsync(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$usedRenderingEngine:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lde/telekom/epub/utils/UtilsCorruptContent$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/utils/UtilsCorruptContent$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p3, p0, Lde/telekom/epub/utils/UtilsCorruptContent$2;->val$usedRenderingEngine:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 186
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 187
    iget-object v2, p0, Lde/telekom/epub/utils/UtilsCorruptContent$2;->val$context:Landroid/content/Context;

    iget-object v3, p0, Lde/telekom/epub/utils/UtilsCorruptContent$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v4, p0, Lde/telekom/epub/utils/UtilsCorruptContent$2;->val$usedRenderingEngine:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lde/telekom/epub/utils/UtilsCorruptContent;->setLastOpenedDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    .line 188
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 189
    sget-object v2, Lde/telekom/epub/utils/UtilsCorruptContent;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setLastOpenedDeliverableAsync took: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
