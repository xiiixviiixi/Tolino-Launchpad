.class public Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;
.super Ljava/lang/Object;
.source "CommandDownloadAcsmDocument.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;,
        Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;",
        ">;"
    }
.end annotation


# static fields
.field private static LOG_TAG:Ljava/lang/String;


# instance fields
.field private acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field private final acsmFilePathLocal:Ljava/lang/String;

.field private final backupAcsmFile:Z

.field private deleteLocalFile:Z

.field private final onDownloadAcsmDocumentListener:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

.field private resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

.field private valueSet:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 152
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;)V
    .locals 1

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->valueSet:Z

    .line 153
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->deleteLocalFile:Z

    .line 154
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->backupAcsmFile:Z

    .line 168
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->deleteLocalFile:Z

    .line 169
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->acsmFilePathLocal:Ljava/lang/String;

    .line 170
    iput-object p3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->onDownloadAcsmDocumentListener:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->deleteLocalFile:Z

    return p0
.end method

.method static synthetic access$302(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->valueSet:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->onDownloadAcsmDocumentListener:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    return-object p0
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 188
    new-instance v0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    .line 190
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 191
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->acsmFilePathLocal:Ljava/lang/String;

    const-string v1, "file:///"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->acsmFilePathLocal:Ljava/lang/String;

    const-string v1, "file://"

    const-string v2, ""

    .line 192
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->acsmFilePathLocal:Ljava/lang/String;

    .line 193
    :goto_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v2

    .line 195
    new-instance v3, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;-><init>(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;Ljava/io/File;)V

    invoke-virtual {v2, v0, v3}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAdobeACSM(Ljava/lang/String;Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)Z

    move-result v0

    goto :goto_1

    .line 197
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    sget-object v1, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->setAcsmErrorType(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V

    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_3

    .line 201
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->onDownloadAcsmDocumentListener:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    if-eqz v0, :cond_2

    .line 202
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    invoke-interface {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;->onDownloadAcsmDocumentFinished(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V

    .line 204
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    return-object v0

    .line 206
    :cond_3
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resultAcsmDataImport:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->onDownloadAcsmDocumentListener:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    if-eqz v0, :cond_4

    .line 208
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    invoke-interface {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;->onDownloadAcsmDocumentFailed(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V

    .line 210
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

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

    .line 31
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->executeCommand()Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    move-result-object v0

    return-object v0
.end method

.method public getAcsmErrorType()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 1

    .line 216
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-object v0
.end method

.method public setAcsmErrorType(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-void
.end method
