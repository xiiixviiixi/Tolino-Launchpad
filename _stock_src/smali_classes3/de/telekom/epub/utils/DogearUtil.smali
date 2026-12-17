.class public Lde/telekom/epub/utils/DogearUtil;
.super Ljava/lang/Object;
.source "DogearUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deleteDogear(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 4

    .line 45
    invoke-static {p2, p3}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    new-array p0, v1, [Ljava/lang/Object;

    const/4 p1, 0x0

    .line 47
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, p0, p1

    const-string p1, "Tried to delete dogears, but deliverable (pubId: %s) was null!"

    invoke-static {p1, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 50
    :cond_0
    invoke-static {p0, v0}, Lde/telekom/epub/business/DataFacade;->getDogearsByDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object p0

    .line 51
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanDogear;

    .line 52
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 53
    invoke-virtual {p2, v1}, Lde/telekom/epub/business/beans/BeanDogear;->setDeleted(Z)V

    .line 54
    invoke-virtual {p2, v1}, Lde/telekom/epub/business/beans/BeanDogear;->setDirty(Z)V

    .line 55
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lde/telekom/epub/business/beans/BeanDogear;->setModified(J)V

    .line 57
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDogear;->getRevision()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_2

    .line 58
    invoke-virtual {v0, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->removeDogear(Lde/telekom/epub/business/beans/BeanDogear;)V

    .line 59
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-static {p2, v2, v3}, Lde/telekom/epub/business/DataFacade;->deleteDogearsFromDb(Ljava/lang/String;J)V

    goto :goto_0

    .line 61
    :cond_2
    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->updateDogear(Lde/telekom/epub/business/beans/BeanDogear;)I

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static getPublicationDogearCfis(Landroid/content/Context;J)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 28
    invoke-static {p0, p1, p2}, Lde/telekom/epub/utils/DogearUtil;->getPublicationDogears(Landroid/content/Context;J)Ljava/util/List;

    move-result-object p0

    .line 29
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 30
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/reader/model/Dogear;

    .line 31
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Dogear;->getCfi()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public static getPublicationDogears(Landroid/content/Context;J)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Dogear;",
            ">;"
        }
    .end annotation

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 18
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/business/DataFacade;->getDogearsByDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object p0

    .line 19
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDogear;

    .line 20
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result p2

    if-nez p2, :cond_0

    .line 21
    new-instance p2, Lde/telekom/epub/reader/model/Dogear;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getDocumentPosition()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getModified()J

    move-result-wide v4

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getBookmarkPrimaryKey()J

    move-result-wide v6

    move-object v1, p2

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/reader/model/Dogear;-><init>(Ljava/lang/String;Ljava/lang/String;JJ)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static saveDogear(Lde/telekom/epub/reader/model/Dogear;J)V
    .locals 12

    .line 37
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    .line 39
    new-instance p2, Lde/telekom/epub/business/beans/BeanDogear;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Dogear;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Dogear;->getCfi()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v5

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Dogear;->getModified()J

    move-result-wide v7

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object v0, p2

    invoke-direct/range {v0 .. v11}, Lde/telekom/epub/business/beans/BeanDogear;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;I)V

    .line 40
    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->addDogearToDatabase(Lde/telekom/epub/business/beans/BeanDogear;)J

    .line 41
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->addDogear(Lde/telekom/epub/business/beans/BeanDogear;)V

    return-void
.end method
