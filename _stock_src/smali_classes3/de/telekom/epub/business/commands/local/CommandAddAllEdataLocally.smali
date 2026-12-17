.class public Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;
.super Ljava/lang/Object;
.source "CommandAddAllEdataLocally.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Lde/telekom/epub/business/beans/BeanResultDataImport;",
        ">;"
    }
.end annotation


# instance fields
.field private fileListToAdd:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final isFileListSet:Z

.field private isInterruptedByCleanUpMethod:Z

.field private final progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Lde/telekom/epub/business/beans/BeanResultDataImport;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Lde/telekom/epub/business/beans/BeanResultDataImport;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->isInterruptedByCleanUpMethod:Z

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->fileListToAdd:Ljava/util/ArrayList;

    .line 39
    iput-object p2, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->isFileListSet:Z

    return-void
.end method

.method private addBooks(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 71
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->isFileListSet:Z

    if-nez v0, :cond_0

    .line 73
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;-><init>()V

    .line 74
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->fileListToAdd:Ljava/util/ArrayList;

    .line 77
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->fileListToAdd:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_c

    .line 82
    :cond_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    .line 85
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->fileListToAdd:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 87
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    if-eqz v3, :cond_2

    int-to-long v4, v2

    .line 88
    invoke-virtual {v3, v4, v5}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->setTotalLength(J)V

    .line 89
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->setProgress(J)V

    :cond_2
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 96
    :cond_3
    :goto_0
    iget-object v6, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->fileListToAdd:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_18

    if-nez v0, :cond_18

    .line 97
    iget-object v6, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->fileListToAdd:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 98
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_4

    new-array v7, v2, [Ljava/lang/Object;

    aput-object v6, v7, v1

    const-string v8, "attempting to import: %s ..."

    .line 99
    invoke-static {v8, v7}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 102
    :cond_4
    invoke-static {v6}, Lde/telekom/epub/business/types/DocumentType;->isSupported(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 103
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_3

    new-array v7, v2, [Ljava/lang/Object;

    aput-object v6, v7, v1

    const-string v6, "ignoring unsupported file: %s"

    .line 104
    invoke-static {v6, v7}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 109
    :cond_5
    sget-object v7, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v7}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_e

    if-eqz v4, :cond_d

    if-nez v5, :cond_6

    .line 119
    :try_start_0
    invoke-static {v1, v2}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    const/4 v5, 0x1

    .line 122
    :cond_6
    new-instance v9, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-direct {v9, v6, v2, v8}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;-><init>(Ljava/lang/String;ZLde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;)V

    .line 123
    invoke-virtual {v9}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->executeCommand()Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    move-result-object v9

    .line 124
    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->getLocalPath()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_7

    const/4 v9, 0x0

    goto :goto_3

    .line 128
    :cond_7
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->increaseNumberOfFailedImportedAcsmFiles()V

    .line 129
    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->getAcsmErrorType()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object v9

    .line 130
    sget-object v10, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne v9, v10, :cond_8

    .line 131
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setErrorDueToMissingAccountActivation(Z)V

    goto :goto_1

    .line 132
    :cond_8
    sget-object v10, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne v9, v10, :cond_9

    .line 133
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setErrorDueToAlreadyAssignedDocument(Z)V

    goto :goto_1

    .line 134
    :cond_9
    sget-object v10, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NETWORK_CONNECTION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne v9, v10, :cond_a

    .line 135
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setErrorDueToMissingInternetConnection(Z)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_a
    :goto_1
    move-object v10, v6

    goto :goto_2

    :catchall_0
    move-exception v7

    goto :goto_5

    .line 141
    :catch_0
    :try_start_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->increaseNumberOfFailedImportedAcsmFiles()V

    .line 142
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setErrorDueToMissingInternetConnection(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object v10, v6

    const/4 v4, 0x0

    :goto_2
    const/4 v9, 0x1

    :goto_3
    if-nez v9, :cond_c

    .line 147
    :try_start_2
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    move-result v11

    if-eqz v11, :cond_b

    const-string v11, "acsm file \'%s\' successfully removed"

    new-array v12, v2, [Ljava/lang/Object;

    aput-object v6, v12, v1

    .line 149
    invoke-static {v11, v12}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_4

    :cond_b
    const-string v11, "failed to remove acsm file: %s"

    new-array v12, v2, [Ljava/lang/Object;

    aput-object v6, v12, v1

    .line 151
    invoke-static {v11, v12}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v7

    move-object v6, v10

    goto :goto_5

    :cond_c
    :goto_4
    move-object v6, v10

    goto :goto_6

    :catchall_2
    move-exception v7

    const/4 v4, 0x0

    :goto_5
    new-array v8, v2, [Ljava/lang/Object;

    aput-object v6, v8, v1

    const-string v6, "failed to download acsm file: %s"

    .line 159
    invoke-static {v7, v6, v8}, Ltimber/log/Timber;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 160
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->increaseNumberOfFailedImportedAcsmFiles()V

    goto/16 :goto_0

    :cond_d
    const/4 v9, 0x1

    goto :goto_6

    :cond_e
    const/4 v9, 0x0

    .line 166
    :goto_6
    :try_start_3
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    invoke-direct {v0, v6, v1, v1, v8}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 170
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 172
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    if-eqz v0, :cond_f

    .line 173
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    const-wide/16 v10, 0x1

    invoke-virtual {v0, v10, v11}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->addProgress(J)V

    :cond_f
    add-int/lit8 v3, v3, 0x1

    .line 176
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "imported: %s"

    new-array v8, v2, [Ljava/lang/Object;

    aput-object v6, v8, v1

    .line 177
    invoke-static {v0, v8}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_10
    if-eqz v7, :cond_11

    if-nez v9, :cond_11

    .line 180
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->increaseNumberOfSuccessfullyImportedAcsmFiles()V

    goto :goto_9

    .line 182
    :cond_11
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->increaseNumberOfSuccessfullyImportedFiles()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_9

    :catchall_3
    move-exception v0

    .line 185
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v8

    if-eqz v8, :cond_12

    new-array v8, v2, [Ljava/lang/Object;

    aput-object v6, v8, v1

    const-string v9, "failed import: %s"

    .line 186
    invoke-static {v0, v9, v8}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 188
    :cond_12
    instance-of v0, v0, Lde/telekom/epub/business/exceptions/WrongAdobeIdException;

    if-eqz v0, :cond_13

    .line 189
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setErrorDueToAlreadyAssignedDocument(Z)V

    .line 190
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setErrorDueToMissingAccountActivation(Z)V

    :cond_13
    const-string v0, "Digital Editions"

    .line 192
    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v7, :cond_15

    if-eqz v0, :cond_14

    goto :goto_7

    .line 196
    :cond_14
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->increaseNumberOfFailedImportedFiles()V

    goto :goto_8

    .line 194
    :cond_15
    :goto_7
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->increaseNumberOfFailedImportedAcsmFiles()V

    .line 198
    :goto_8
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setErrorDueToAddDocument(Z)V

    .line 200
    :goto_9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->isInterruptedByCleanUpMethod:Z

    if-eqz v0, :cond_16

    goto :goto_a

    :cond_16
    const/4 v0, 0x0

    goto :goto_b

    :cond_17
    :goto_a
    const/4 v0, 0x1

    :goto_b
    if-eqz v0, :cond_3

    .line 201
    iget-object v6, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    if-eqz v6, :cond_3

    .line 202
    invoke-virtual {v6}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onCallCanceled()V

    goto/16 :goto_0

    .line 205
    :cond_18
    invoke-virtual {p1, v3}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setNumberOfSuccessfullyImportedFiles(I)V

    return-void

    .line 78
    :cond_19
    :goto_c
    invoke-virtual {p1, v1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setNumberOfSuccessfullyImportedFiles(I)V

    return-void
.end method

.method private addFonts(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
    .locals 1

    const/4 v0, 0x0

    .line 210
    invoke-static {v0, p1}, Lde/telekom/epub/ui/types/FontType;->importFonts(ZLde/telekom/epub/business/beans/BeanResultDataImport;)V

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 2

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->isInterruptedByCleanUpMethod:Z

    .line 51
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "cleanupAndClose: interrupt thread"

    .line 52
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public executeCommand()Lde/telekom/epub/business/beans/BeanResultDataImport;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 62
    new-instance v0, Lde/telekom/epub/business/beans/BeanResultDataImport;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanResultDataImport;-><init>()V

    .line 64
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->addBooks(Lde/telekom/epub/business/beans/BeanResultDataImport;)V

    .line 65
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->addFonts(Lde/telekom/epub/business/beans/BeanResultDataImport;)V

    return-object v0
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanResultDataImport;

    move-result-object v0

    return-object v0
.end method
