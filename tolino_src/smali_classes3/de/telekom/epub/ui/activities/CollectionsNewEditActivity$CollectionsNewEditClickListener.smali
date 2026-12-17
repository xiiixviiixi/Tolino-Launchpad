.class Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;
.super Ljava/lang/Object;
.source "CollectionsNewEditActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CollectionsNewEditClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$1;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;-><init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 12

    .line 47
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_a

    .line 48
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 55
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :cond_1
    const/4 v4, 0x0

    .line 58
    :goto_0
    iget-object v5, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$200(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Z

    move-result v5

    const-string v6, "de.telekom.epub.intent.EXTRA_COLLECTION"

    const/4 v7, -0x1

    if-eqz v5, :cond_4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$300(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Z

    move-result v5

    if-nez v5, :cond_4

    if-eqz v3, :cond_3

    if-eqz v4, :cond_2

    goto :goto_1

    .line 67
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$600(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 60
    :cond_3
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DataFacade;->renameCollection(JLjava/lang/String;)V

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanCollections;->setCollectionName(Ljava/lang/String;)V

    .line 62
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-virtual {v0, v7, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->setResult(ILandroid/content/Intent;)V

    .line 65
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$500(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    goto/16 :goto_4

    :cond_4
    if-eqz v3, :cond_6

    if-eqz v4, :cond_5

    goto :goto_2

    .line 111
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$600(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 72
    :cond_6
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v10

    add-long/2addr v8, v10

    if-eqz v4, :cond_7

    .line 74
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 75
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "isDeleted"

    invoke-virtual {p1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 76
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "lastModified"

    invoke-virtual {p1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 77
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v2, p1, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->updateCollection(Landroid/content/ContentValues;J)I

    goto :goto_3

    .line 81
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    new-instance v2, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v2}, Lde/telekom/epub/business/beans/BeanCollections;-><init>()V

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$402(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Lde/telekom/epub/business/beans/BeanCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Lde/telekom/epub/business/beans/BeanCollections;->setLastModified(J)V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanCollections;->setCollectionName(Ljava/lang/String;)V

    .line 84
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p1

    const-string v0, "collection"

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanCollections;->setCategory(Ljava/lang/String;)V

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->createCollection(Lde/telekom/epub/business/beans/BeanCollections;)J

    move-result-wide v2

    .line 86
    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getCollection(J)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    .line 88
    :goto_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$700(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 89
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 90
    invoke-virtual {p1, v6, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 91
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-virtual {v0, v7, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->setResult(ILandroid/content/Intent;)V

    .line 92
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$500(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    return-void

    .line 95
    :cond_8
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfDeliverables()I

    move-result p1

    if-nez p1, :cond_9

    .line 96
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.telekom.epub.application.EXTRA_NO_DELIVERABLES"

    .line 97
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-virtual {v0, v7, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->setResult(ILandroid/content/Intent;)V

    .line 99
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$500(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    return-void

    .line 103
    :cond_9
    new-instance p1, Landroid/content/Intent;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    const-class v3, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 104
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    const-string v0, "com.telekom.epub.application.EXTRA_PK_COLLECTION"

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_NEW"

    .line 105
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-virtual {v0, v7, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->setResult(ILandroid/content/Intent;)V

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    const/16 v1, 0xc

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 108
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$500(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    goto :goto_4

    .line 114
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$800(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_b

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$500(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    goto :goto_4

    .line 116
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$900(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_c

    .line 117
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$500(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    :cond_c
    :goto_4
    return-void
.end method
