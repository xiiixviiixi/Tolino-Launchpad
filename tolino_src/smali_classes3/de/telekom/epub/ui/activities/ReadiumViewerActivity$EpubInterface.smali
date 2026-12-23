.class public Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EpubInterface"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 2355
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAnnotationData(Ljava/lang/String;)V
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2732
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "annotationData="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; lastComment="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastComment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    const/4 v0, 0x0

    .line 2740
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "contentCFI"

    .line 2741
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2743
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    move-object p1, v0

    .line 2746
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lde/telekom/epub/dom/LocationFactory;->convertCfiToRMSDK(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2747
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "newLocation[0] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    aget-object v4, p1, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " newLocation[1] = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    aget-object v5, p1, v4

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2749
    new-instance v1, Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanComment;-><init>()V

    .line 2751
    aget-object v2, p1, v3

    aget-object p1, p1, v4

    invoke-virtual {v1, v2, p1}, Lde/telekom/epub/business/beans/BeanComment;->setRange(Ljava/lang/String;Ljava/lang/String;)V

    .line 2752
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getCommentsByDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanComment;

    .line 2753
    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanComment;->comparePosition(Lde/telekom/epub/business/beans/BeanComment;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v1, v2

    const/4 v3, 0x1

    .line 2759
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    const-string p1, ""

    .line 2763
    :cond_2
    invoke-virtual {v1, p1}, Lde/telekom/epub/business/beans/BeanComment;->setMarkedBookText(Ljava/lang/String;)V

    .line 2764
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastComment:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerComment(Ljava/lang/String;)V

    .line 2765
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v7

    add-long/2addr v5, v7

    invoke-virtual {v1, v5, v6}, Lde/telekom/epub/business/beans/BeanComment;->setLastEdited(J)V

    .line 2766
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lde/telekom/epub/business/beans/BeanComment;->setDeliverableId(Ljava/lang/String;)V

    .line 2767
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lde/telekom/epub/business/beans/BeanComment;->setUuid(Ljava/lang/String;)V

    .line 2768
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Lde/telekom/epub/business/beans/BeanComment;->setDeliverablePrimaryKey(J)V

    .line 2769
    invoke-virtual {v1, v4}, Lde/telekom/epub/business/beans/BeanComment;->setDirty(Z)V

    if-eqz v3, :cond_3

    .line 2772
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->updateComment(Lde/telekom/epub/business/beans/BeanComment;)I

    move-result p1

    int-to-long v2, p1

    goto :goto_1

    .line 2774
    :cond_3
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->addComment(Lde/telekom/epub/business/beans/BeanComment;)J

    move-result-wide v2

    .line 2776
    :goto_1
    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanComment;->setPrimaryKey(J)V

    .line 2777
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v5, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, v5, v1, v4}, Lde/telekom/epub/ui/controller/ControllerHighlights;->createCommentClippingText(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/beans/BeanComment;Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->appendClippingTextToFile(Ljava/lang/String;)V

    .line 2779
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object v1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

    .line 2780
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object v0, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastComment:Ljava/lang/String;

    .line 2781
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->reloadHighlight(J)V

    :cond_4
    return-void
.end method

.method public getBookmarkData(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2718
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bookmarkData="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2719
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const-string v0, "undefined"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2720
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 2723
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 2724
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bookmarkPosition"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2725
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 2726
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    :cond_0
    return-void
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2830
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v0

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public loadHighlights(I)V
    .locals 12
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2788
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_0

    return-void

    .line 2791
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "loadHighlights()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2792
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getCommentsByDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v0

    .line 2795
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_8

    .line 2797
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanComment;

    if-eqz v4, :cond_7

    .line 2799
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v5

    .line 2800
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    if-eqz v6, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_7

    .line 2803
    iget-object v8, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v8}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object v8, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v8}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3

    :cond_2
    iget-object v8, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    .line 2804
    invoke-static {v8}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    const/4 v5, 0x1

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    :goto_2
    const/4 v6, -0x1

    if-eq p1, v6, :cond_6

    .line 2805
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v8

    int-to-long v10, p1

    cmp-long v6, v8, v10

    if-nez v6, :cond_5

    goto :goto_3

    :cond_5
    const/4 v7, 0x0

    :cond_6
    :goto_3
    if-eqz v5, :cond_7

    if-eqz v7, :cond_7

    .line 2807
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "loadHighlights(): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " - "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2808
    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v5

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lde/telekom/epub/dom/LocationFactory;->convertRMSDKToCfi(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v5

    .line 2809
    iget-object v6, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v6}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v6

    invoke-virtual {v5}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->getIdref()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->getElementCfi()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v8

    invoke-virtual {v6, v7, v5, v8, v9}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->addHighlight(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method public onContentLoaded()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2594
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onContentLoaded"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2595
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onWebviewLoadingComplete()V

    .line 2596
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v2, "READIUM"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/utils/UtilsCorruptContent;->setLastOpenedDeliverableAsync(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    .line 2598
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefReaderShowInfo()Z

    move-result v0

    .line 2599
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showFontDialog:Z

    if-eqz v1, :cond_0

    .line 2600
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showFontDialog:Z

    .line 2601
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showFontDialog()V

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 2602
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2603
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2604
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$6;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2614
    :cond_1
    :goto_0
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    return-void
.end method

.method public onGetCFIForPage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "contentCFI"

    .line 2649
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "firstVisibileBookmarkData = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " lastVisibleBookmarkData = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    const-string v1, "undefined"

    .line 2650
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz p2, :cond_4

    .line 2651
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 2654
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2655
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3202(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2656
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2657
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2659
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 2665
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "NaN"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2666
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2669
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 2670
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v0, v1, v2, v3}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearOnCurrentPage(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 2671
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0, p2, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    .line 2675
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    .line 2676
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 2677
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    .line 2679
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isNavigating:Z

    .line 2681
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageChangeListener:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p1, v0, v1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->onPageChanged(DZ)V

    .line 2683
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 2684
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2685
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 2688
    :cond_3
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$9;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$9;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 2700
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 2701
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 2702
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initPageSlider()V

    .line 2703
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$10;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$10;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2709
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initDogearController()V

    .line 2710
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6302(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    :cond_4
    return-void
.end method

.method public onGetCfiForChapter(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2819
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cfi for chapter = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " tocIndex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "undefined"

    .line 2821
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2822
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 2823
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onGetTextOfNode(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2836
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "undefined"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2837
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rmsdkLocation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "text = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2838
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->addDogearAsync(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    :cond_1
    return-void
.end method

.method public onHighlightClicked(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_0

    const-string v0, "undefined"

    .line 2456
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2459
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "relativeLeft"

    .line 2460
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "relativeTop"

    .line 2461
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "relativeRight"

    .line 2462
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "relativeBottom"

    .line 2463
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2465
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 2466
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-double v6, p1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int p1, v4

    :try_start_1
    iput p1, v3, Landroid/graphics/Rect;->left:I

    .line 2467
    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    int-to-double v6, p1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int p1, v4

    :try_start_2
    iput p1, v3, Landroid/graphics/Rect;->right:I

    .line 2468
    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getHeight()I

    move-result p1
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    int-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v4

    :try_start_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result p1
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    int-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v1, v4

    double-to-int p1, v1

    :try_start_4
    iput p1, v3, Landroid/graphics/Rect;->top:I

    .line 2469
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getHeight()I

    move-result p1
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    int-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v4

    :try_start_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result p1
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    int-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v4

    double-to-int p1, v0

    :try_start_6
    iput p1, v3, Landroid/graphics/Rect;->bottom:I

    .line 2470
    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1

    .line 2472
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getCommentByPrimaryKey(J)Lde/telekom/epub/business/beans/BeanComment;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2476
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p1, p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

    .line 2477
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;

    invoke-direct {v0, p0, v3, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;Landroid/graphics/Rect;Lde/telekom/epub/business/beans/BeanComment;)V

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2493
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onIsMediaOverlayAvailable(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2624
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onIsMediaOverlayAvailable:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2626
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$7;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onLinkClickEvent(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_1

    .line 2382
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "undefined"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 2388
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "href"

    .line 2389
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2392
    :try_start_1
    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    const-string v2, "elementCfi"

    .line 2393
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "contentCFI"

    .line 2394
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    move-object p1, v0

    .line 2397
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 2399
    :cond_0
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1, p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    move-result-object p1

    .line 2400
    new-instance v0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    invoke-direct {v0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdrefAndCfi(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v0

    .line 2402
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;Lorg/readium/sdk/android/launcher/model/OpenPageRequest;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public onMediaOverlayStatusChanged(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2636
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMediaOverlayStatusChanged:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2639
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$8;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onNormalClickEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onNormalClickEvent()"

    .line 2417
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2418
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 2420
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2421
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    .line 2422
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    return-void

    .line 2426
    :cond_1
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int p1, v0

    .line 2427
    invoke-static {p2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    .line 2428
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p2

    int-to-float p2, p2

    int-to-float p1, p1

    const/high16 v0, 0x40400000    # 3.0f

    div-float/2addr p2, v0

    cmpg-float v0, p1, p2

    if-gez v0, :cond_2

    .line 2430
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousPage()V

    goto :goto_0

    :cond_2
    cmpl-float v0, p1, p2

    if-lez v0, :cond_4

    const/high16 v0, 0x40000000    # 2.0f

    mul-float p2, p2, v0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_4

    .line 2432
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2433
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 2434
    sget-object p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->self:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    sput-object p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    .line 2436
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$2;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$2;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 2443
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isAfterLastPage()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2444
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 2445
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showRecommendations()V

    goto :goto_0

    .line 2447
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->nextPage()V

    :goto_0
    return-void
.end method

.method public onPageLoaded()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2619
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPageLoaded"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPaginationChanged(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2501
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPaginationChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2504
    :try_start_0
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->fromJson(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/PaginationInfo;

    move-result-object p1

    .line 2505
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->getOpenPages()Ljava/util/List;

    move-result-object p1

    .line 2506
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 2507
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/launcher/model/Page;

    .line 2508
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;Lorg/readium/sdk/android/launcher/model/Page;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2565
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onReaderInitialized()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2579
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReaderInitialized\nopenPageRequestData: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2581
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v0

    if-eqz v0, :ori_pending

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->initializeHighlight()V

    .line 2582
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$5;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :preload_not_ready

    :ori_pending
    const/4 v0, 0x1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean v0, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReaderReady:Z

    :preload_not_ready
    return-void
.end method

.method public onSearchFinished(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2360
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 2361
    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p1

    .line 2362
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/search/readium/SearchListener;

    move-result-object p2

    invoke-interface {p2, p1, v0}, Lde/telekom/epub/search/readium/SearchListener;->onSearchFinished(Ljava/util/UUID;Lorg/json/JSONArray;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2364
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onSearchProgress(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2371
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 2372
    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p1

    .line 2373
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/search/readium/SearchListener;

    move-result-object p2

    invoke-interface {p2, p1, v0}, Lde/telekom/epub/search/readium/SearchListener;->onSearchProgress(Ljava/util/UUID;Lorg/json/JSONArray;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2375
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onSettingsApplied()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2571
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onSettingsApplied"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2573
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 2574
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method
