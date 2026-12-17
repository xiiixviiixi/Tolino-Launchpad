.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "AddLocalFilesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AddLocalFilesProgressListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
        "Lde/telekom/epub/business/beans/BeanResultDataImport;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method

.method private appendCombinedSuccessMessage(Ljava/lang/StringBuilder;II)V
    .locals 5

    if-gtz p2, :cond_0

    if-gtz p3, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    .line 346
    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendFontSuccessMessage(Ljava/lang/StringBuilder;I)V

    goto/16 :goto_0

    :cond_1
    if-nez p3, :cond_2

    .line 348
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendFileSuccessMessage(Ljava/lang/StringBuilder;I)V

    goto :goto_0

    .line 350
    :cond_2
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendNewLineIfNeeded(Ljava/lang/StringBuilder;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_3

    if-ne p3, v0, :cond_3

    .line 352
    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const p3, 0x7f0e0518

    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    if-le p2, v0, :cond_4

    if-ne p3, v0, :cond_4

    .line 354
    iget-object p3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v2, 0x7f0e0519

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v1

    invoke-virtual {p3, v2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    if-ne p2, v0, :cond_5

    if-le p3, v0, :cond_5

    .line 356
    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v2, 0x7f0e051a

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v0, v1

    invoke-virtual {p2, v2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    if-le p2, v0, :cond_6

    if-le p3, v0, :cond_6

    .line 358
    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v3, 0x7f0e051b

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, v0

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    :goto_0
    return-void
.end method

.method private appendDeletedFontSuccessMessage(Ljava/lang/StringBuilder;I)V
    .locals 4

    if-lez p2, :cond_1

    .line 398
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendNewLineIfNeeded(Ljava/lang/StringBuilder;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 400
    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f0e051c

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 402
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v2, 0x7f0e051d

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v3

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    return-void
.end method

.method private appendFileSuccessMessage(Ljava/lang/StringBuilder;I)V
    .locals 4

    if-lez p2, :cond_1

    .line 365
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendNewLineIfNeeded(Ljava/lang/StringBuilder;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 367
    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f0e0512

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 369
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v2, 0x7f0e0513

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v3

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    return-void
.end method

.method private appendFontFailureMessage(Ljava/lang/StringBuilder;I)V
    .locals 4

    if-lez p2, :cond_1

    .line 387
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendNewLineIfNeeded(Ljava/lang/StringBuilder;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 389
    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f0e0516

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 391
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v2, 0x7f0e0517

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v3

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    return-void
.end method

.method private appendFontSuccessMessage(Ljava/lang/StringBuilder;I)V
    .locals 4

    if-lez p2, :cond_1

    .line 376
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendNewLineIfNeeded(Ljava/lang/StringBuilder;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 378
    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f0e0514

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 380
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v2, 0x7f0e0515

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v3

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    return-void
.end method

.method private appendNewLineIfNeeded(Ljava/lang/StringBuilder;)V
    .locals 1

    .line 337
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/16 v0, 0xa

    .line 338
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method private getGoToLastReadBookListener(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .line 257
    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-object v0
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 2

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$1;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 102
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
    .locals 13

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$000(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v1, 0x7f0e051e

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 127
    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$3;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;)V

    .line 136
    new-instance v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$4;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;)V

    .line 147
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    const/4 v3, 0x1

    .line 148
    invoke-virtual {v2, v3, v3}, Lde/telekom/epub/persistence/db/DbHelper;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v2

    .line 150
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->getGoToLastReadBookListener(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v4

    .line 151
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfSuccessfullyImportedFiles()I

    move-result v6

    .line 152
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfSuccessfullyImportedFonts()I

    move-result v7

    .line 153
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfFailedImportedFonts()I

    move-result v8

    .line 154
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfSuccessfullyDeletedFonts()I

    move-result p1

    if-nez v6, :cond_0

    if-nez v7, :cond_0

    if-nez v8, :cond_0

    .line 157
    iget-object v9, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v9}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    :cond_0
    const/4 v9, 0x0

    if-gtz v6, :cond_2

    if-lez v7, :cond_1

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v10, 0x1

    :goto_1
    if-lez v8, :cond_3

    const/4 v11, 0x1

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    :goto_2
    if-eqz v10, :cond_4

    if-nez v11, :cond_4

    const v10, 0x7f0e02f8

    const v11, 0x7f0e02f8

    goto :goto_3

    :cond_4
    if-eqz v11, :cond_5

    if-nez v10, :cond_5

    const v10, 0x7f0e02fc

    const v11, 0x7f0e02fc

    goto :goto_3

    :cond_5
    const/4 v11, 0x0

    :goto_3
    if-lez v7, :cond_6

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    goto :goto_4

    :cond_6
    const/4 v2, 0x0

    :goto_4
    if-lez v6, :cond_7

    const/4 v10, 0x1

    goto :goto_5

    :cond_7
    const/4 v10, 0x0

    .line 179
    :goto_5
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v8, :cond_8

    .line 181
    invoke-direct {p0, v12, v6, v7}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendCombinedSuccessMessage(Ljava/lang/StringBuilder;II)V

    goto :goto_6

    .line 183
    :cond_8
    invoke-direct {p0, v12, v6}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendFileSuccessMessage(Ljava/lang/StringBuilder;I)V

    .line 184
    invoke-direct {p0, v12, v7}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendFontSuccessMessage(Ljava/lang/StringBuilder;I)V

    .line 185
    invoke-direct {p0, v12, v8}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendFontFailureMessage(Ljava/lang/StringBuilder;I)V

    .line 187
    :goto_6
    invoke-direct {p0, v12, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->appendDeletedFontSuccessMessage(Ljava/lang/StringBuilder;I)V

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v6, 0x7f0e01af

    invoke-virtual {p1, v6}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x0

    if-eqz v10, :cond_9

    .line 196
    iget-object v6, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v7, 0x7f0e0520

    invoke-virtual {v6, v7}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_7

    :cond_9
    move-object v1, v6

    :goto_7
    if-eqz v2, :cond_b

    const v2, 0x7f0e051f

    if-eqz v10, :cond_a

    .line 201
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    move-object v7, p1

    move-object v10, v1

    move-object v8, v4

    goto :goto_8

    .line 204
    :cond_a
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object v7, p1

    move-object v8, v0

    move-object v10, v4

    goto :goto_9

    :cond_b
    move-object v7, p1

    move-object v8, v0

    move-object v10, v1

    :goto_8
    move-object v1, v6

    :goto_9
    if-eqz v10, :cond_c

    const/4 v4, 0x1

    goto :goto_a

    :cond_c
    const/4 v4, 0x0

    .line 215
    :goto_a
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;

    move-object v2, v0

    move-object v3, p0

    move-object v6, v12

    move-object v9, v1

    invoke-direct/range {v2 .. v11}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;ZLjava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;I)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 83
    check-cast p1, Lde/telekom/epub/business/beans/BeanResultDataImport;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->onCallFinished(Lde/telekom/epub/business/beans/BeanResultDataImport;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 2

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
