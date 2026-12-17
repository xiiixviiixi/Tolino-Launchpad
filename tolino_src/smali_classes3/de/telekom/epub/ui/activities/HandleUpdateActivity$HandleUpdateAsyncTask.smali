.class Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;
.super Landroid/os/AsyncTask;
.source "HandleUpdateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HandleUpdateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HandleUpdateAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private mustReImport:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 80
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->mustReImport:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Lde/telekom/epub/ui/activities/HandleUpdateActivity$1;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;-><init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V

    return-void
.end method

.method private detectAlreadyExistingLoanedDocuments()V
    .locals 7

    .line 352
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectDocumentDeliverablesWithContentPath()Landroid/database/Cursor;

    move-result-object v0

    .line 353
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 354
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 355
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result v0

    .line 356
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 357
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 360
    :try_start_0
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v5

    sget-object v6, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v5, v6, :cond_1

    .line 361
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 362
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 363
    invoke-static {v5}, Lde/telekom/epub/ui/utils/EpubParser;->getLoanProperties(Ljava/io/File;)Landroid/content/ContentValues;

    move-result-object v3

    move-object v4, v3

    goto :goto_1

    .line 365
    :cond_1
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v5

    sget-object v6, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne v5, v6, :cond_2

    if-eqz v0, :cond_2

    .line 366
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->getLoanPropertiesFromRmsdkDocument(Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v4

    :cond_2
    :goto_1
    if-eqz v4, :cond_0

    .line 369
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v3

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 372
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v3

    const-string v4, "deliverable can\'t be check if is a loan items."

    invoke-static {v3, v4, v2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private getLoanPropertiesFromRmsdkDocument(Ljava/lang/String;)Landroid/content/ContentValues;
    .locals 8

    const-string v0, "file://"

    .line 386
    new-instance v7, Lde/telekom/epub/dom/rmsdk/RMDocument;

    invoke-direct {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;-><init>()V

    .line 389
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v2, p1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_0
    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, v7

    .line 390
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/dom/rmsdk/RMDocument;->open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 392
    :catch_0
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unable to open document "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 396
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getExpirationDate()J

    move-result-wide v2

    .line 397
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getLoanID()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1

    if-eqz v0, :cond_3

    .line 398
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 399
    :cond_1
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 400
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "loanExpirationDate"

    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    if-eqz v0, :cond_2

    .line 401
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "loanId"

    .line 402
    invoke-virtual {v1, v4, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    :cond_2
    sget-boolean v4, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v4, :cond_3

    .line 405
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "found existing loaned document: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "document.getExpirationDate(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "document.getLoanID(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    :cond_3
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->close()V

    :cond_4
    return-object v1
.end method

.method private handleUpdate()Z
    .locals 5

    .line 471
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefEPubApplicationVersionCodeStore()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x1

    goto/16 :goto_e

    :pswitch_0
    const/4 v0, 0x1

    goto/16 :goto_d

    :pswitch_1
    const/4 v0, 0x1

    goto/16 :goto_c

    :pswitch_2
    const/4 v0, 0x1

    goto/16 :goto_b

    :pswitch_3
    const/4 v0, 0x1

    goto/16 :goto_a

    :pswitch_4
    const/4 v0, 0x1

    goto/16 :goto_9

    :pswitch_5
    const/4 v0, 0x1

    goto/16 :goto_8

    :pswitch_6
    const/4 v0, 0x1

    goto/16 :goto_7

    :pswitch_7
    const/4 v0, 0x1

    goto/16 :goto_6

    :pswitch_8
    const/4 v0, 0x1

    goto :goto_5

    :pswitch_9
    const/4 v0, 0x1

    goto :goto_4

    :pswitch_a
    const/4 v0, 0x1

    goto :goto_3

    :pswitch_b
    const/4 v0, 0x1

    goto :goto_2

    :pswitch_c
    const/4 v0, 0x1

    goto :goto_1

    :pswitch_d
    const/4 v0, 0x1

    goto :goto_0

    .line 479
    :pswitch_e
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV3toV4()Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_0

    .line 482
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 483
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV4toV5()Z

    move-result v0

    .line 484
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_0
    :goto_1
    if-eqz v0, :cond_1

    .line 488
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/4 v3, 0x5

    invoke-virtual {v0, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 489
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV5toV6()Z

    move-result v0

    .line 490
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_1
    :goto_2
    if-eqz v0, :cond_2

    .line 494
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/4 v3, 0x6

    invoke-virtual {v0, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 495
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV6toV7()Z

    move-result v0

    .line 496
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_2
    :goto_3
    if-eqz v0, :cond_3

    .line 500
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/4 v3, 0x7

    invoke-virtual {v0, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 501
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV7toV8()Z

    move-result v0

    .line 502
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_3
    :goto_4
    if-eqz v0, :cond_4

    .line 506
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 507
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV8toV9()V

    .line 508
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_4
    :goto_5
    if-eqz v0, :cond_5

    .line 512
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 513
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v3, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefReaderShowInfo(Z)V

    .line 514
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_5
    :goto_6
    if-eqz v0, :cond_6

    .line 518
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 519
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV10toV11()V

    .line 520
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_6
    :goto_7
    if-eqz v0, :cond_7

    .line 524
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 525
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV11toV12()V

    .line 526
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_7
    :goto_8
    if-eqz v0, :cond_8

    .line 530
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0xc

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 531
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV12toV13()V

    .line 532
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_8
    :goto_9
    if-eqz v0, :cond_9

    .line 536
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0xd

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 537
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v4, "de.telekom.epub.PREFS_ROUTE_TO_GUIDED_TOUR_ON_HOME"

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 538
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV13toV14()V

    .line 539
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_9
    :goto_a
    if-eqz v0, :cond_a

    .line 543
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0xe

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 544
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV14toV15()V

    .line 545
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_a
    :goto_b
    if-eqz v0, :cond_c

    .line 549
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0xf

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 551
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "1.9.3"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 552
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->startMigrationProcessWithCleanup()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 554
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v3, v2}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$802(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Z)Z

    .line 557
    :cond_b
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_c
    :goto_c
    if-eqz v0, :cond_d

    .line 561
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 562
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->updateV16toV17()V

    .line 563
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V

    :cond_d
    :goto_d
    if-eqz v0, :cond_f

    .line 567
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 569
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "10.5.0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 570
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->startMigrationProcessWithCleanup()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 572
    iget-object v3, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v3, v2}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$802(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Z)Z

    .line 575
    :cond_e
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->printUpdateSuccess(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_e

    :catch_0
    move-exception v0

    .line 580
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v3

    const-string v4, "An error occurred during handle update process. Increase failure counter."

    invoke-static {v3, v4, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :cond_f
    :goto_e
    if-eqz v0, :cond_11

    .line 584
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$900(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V

    .line 585
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$1000(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V

    .line 586
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->mustReImport:Z

    if-eqz v2, :cond_10

    .line 587
    invoke-static {}, Lde/telekom/epub/application/Globals;->lockFileSystemEvents()V

    .line 589
    :cond_10
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    .line 590
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->refreshLastOTAMillis()V

    .line 591
    sput v1, Lde/telekom/epub/application/Globals;->handleUpdateRetryCounter:I

    .line 593
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v3, ""

    invoke-virtual {v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setDebugSettingsLastOpenCode(Ljava/lang/String;)V

    .line 594
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v2, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setDebugDialogQuickAccessButtonEnabled(Z)V

    goto :goto_f

    .line 596
    :cond_11
    sget v1, Lde/telekom/epub/application/Globals;->handleUpdateRetryCounter:I

    add-int/2addr v1, v2

    sput v1, Lde/telekom/epub/application/Globals;->handleUpdateRetryCounter:I

    :goto_f
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private printUpdateSuccess(Z)V
    .locals 4

    .line 656
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 657
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefEPubApplicationVersionCodeStore()I

    move-result v0

    .line 658
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleUpdate from:+"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private proceedMigration()V
    .locals 4

    .line 647
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    .line 648
    new-instance v1, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    const/4 v2, 0x1

    .line 649
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->setFinishActivityWhenDone(Z)V

    .line 650
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->addRequestListener(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;)V

    .line 651
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectLanguage(Ljava/util/Locale;)V

    return-void
.end method

.method private removePrefDeprecatedFontSettings()V
    .locals 2

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_FONTTYPE"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_TEXT_FRAME_SIZE"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_TEXT_ALIGN"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_FONT_LINE_HEIGHT"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method private startMigrationProcessWithCleanup()Z
    .locals 2

    .line 632
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 634
    :try_start_0
    new-instance v0, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/login/CommandLogout;-><init>(Ljava/lang/String;)V

    .line 635
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/login/CommandLogout;->execute()V

    .line 636
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resetResellerConfig()V

    .line 637
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->deleteAllExtracts()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 640
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method private updateV10toV11()V
    .locals 2

    .line 178
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "currentReading"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 180
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->removeAdobeIdProperty()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 182
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private updateV11toV12()V
    .locals 6

    .line 196
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetResellerTimestamp()V

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefResellerConfigurationJSON()Ljava/lang/String;

    move-result-object v0

    .line 198
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSelectedResellerId()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_1

    .line 202
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "resellerConfigResponse"

    .line 203
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "m_id"

    .line 204
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 205
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 206
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_1

    .line 208
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v2, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSelectedResellerId(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 212
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to retrieve the resellerId from old locally stored resellerConfig, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 216
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RellerId is already set as preference value, old resellerConfig has not to be parsed."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    if-lez v1, :cond_2

    .line 221
    :try_start_1
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string v2, "update: Get the new resellerConfig from the v2 interface"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>()V

    .line 223
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->execute()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 225
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to retrieve the resellerConfig from the v2 interface, is client offline?, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_2
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz v0, :cond_3

    .line 232
    :try_start_2
    new-instance v1, Lde/telekom/epub/business/commands/local/CommandMigrateResellerConfig;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/commands/local/CommandMigrateResellerConfig;-><init>(Ljava/lang/String;)V

    .line 233
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/local/CommandMigrateResellerConfig;->execute()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    .line 235
    :catch_2
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Migration of local v1 resellerConfig to v2 structure failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    :cond_3
    :goto_2
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    return-void
.end method

.method private updateV12toV13()V
    .locals 3

    .line 254
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$700(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_FIRST_TIME_IMPORT_IS_FINSHED"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_FIRST_TIME_IMPORT_IS_STARTED"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_UPDATE_AVAILABLE"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_UPDATE_IS_OPTIONAL"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 264
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string v2, "An error occurred during upgrade to version 1.7.1. Continue with next step. "

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private updateV13toV14()V
    .locals 3

    .line 277
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefReaderShowInfo(Z)V

    .line 278
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOption()Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->PURCHASE_DATE:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v1, :cond_0

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefSortingOptionAll()V

    .line 281
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_IS_SHOW_LIBRARY"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 282
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_SHOW_COLLECTION_ID"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 283
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->removePrefDeprecatedFontSettings()V

    .line 284
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 286
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string v2, "An error occurred during upgrade to version 1.8.0. Continue with next step. "

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private updateV14toV15()V
    .locals 5

    const-string v0, "cover_images_trans"

    const-string v1, "thumb_cache"

    .line 308
    :try_start_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 310
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/utils/Utils;->deleteFileRecursive(Ljava/lang/String;)Z

    .line 311
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 313
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/utils/Utils;->deleteFileRecursive(Ljava/lang/String;)Z

    .line 314
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 315
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 317
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/utils/Utils;->deleteFileRecursive(Ljava/lang/String;)Z

    .line 318
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 320
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFileRecursive(Ljava/lang/String;)Z

    .line 322
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_SETTINGS_WIFI_IS_FLIGHT_MODE_ENABLED"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 323
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_SETTINGS_WAS_WIFI_ACTIVE_BEFORE_FLIGHT_MODE"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 324
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_CLEAR_COVER_IMAGES_FROM_SDCARD"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 325
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_HOMESCREEN_CLEANUP_TIMESTAMP"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 326
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->detectAlreadyExistingLoanedDocuments()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 328
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string v2, "An error occurred during upgrade to version 1.9.0. Continue with next step. "

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private updateV16toV17()V
    .locals 2

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_HYPHENDICTDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "hyph_de.dic"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 338
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 339
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAssetsIfNecessary()V

    .line 341
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefReaderShowInfo()V

    :cond_1
    return-void
.end method

.method private updateV3toV4()Z
    .locals 2

    .line 93
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_REAGL_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefRefreshrate(I)V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private updateV4toV5()Z
    .locals 3

    .line 105
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_FORCE_LOGIN"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_IS_UPDATE_INSTALLATION_DONE"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v1, "de.telekom.epub.PREFS_SETTINGS_IS_FRONTLIGHT_DIALOG_OPENED"

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 115
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$000(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$100(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 118
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string v2, "An error occurred during upgrade to version 1.3.x. Continue with next step. "

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method private updateV5toV6()Z
    .locals 3

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "stay_on_while_plugged_in"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    const/4 v0, 0x1

    return v0
.end method

.method private updateV6toV7()Z
    .locals 4

    const/4 v0, 0x1

    .line 132
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v2, "de.telekom.epub.PREFS_UPDATE_SOFTWARE_UPDATE_IS_DONE"

    invoke-virtual {v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 133
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v2, "de.telekom.epub.PREFS_UPDATE_VERSION_CODE_LOWER_THAN_FIVE"

    invoke-virtual {v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 134
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const-string v2, "de.telekom.epub.PREFS_INSERT_NEW_DEMO_CONTENT"

    invoke-virtual {v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 137
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$300(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V

    .line 138
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$400(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V

    .line 140
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->mustReImport:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 142
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v2

    const-string v3, "An error occurred during upgrade to version 1.4.x. Continue with next step. "

    invoke-static {v2, v3, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return v0
.end method

.method private updateV7toV8()Z
    .locals 3

    .line 156
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$500(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z

    .line 157
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$600(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z

    .line 159
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_HYPHENDICTDIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 160
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAssetsIfNecessary()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 162
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string v2, "An error occurred during upgrade to version 1.5.x. Continue with next step. "

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private updateV8toV9()V
    .locals 1

    .line 170
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->removeFacebookAccessTokenProperty()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 172
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 1

    .line 85
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->handleUpdate()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 75
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 609
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 610
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->hideProgressDialog()V

    .line 611
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 612
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->mustReImport:Z

    if-eqz p1, :cond_0

    .line 613
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$1100(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Z)V

    goto :goto_0

    .line 614
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$800(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 615
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->proceedMigration()V

    return-void

    .line 619
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->finish()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 75
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 625
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 626
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->showProgressDialog(ZZ)V

    .line 627
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    const v1, 0x7f0e05da

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->updateProgressDialogMessage(Ljava/lang/String;)V

    return-void
.end method
