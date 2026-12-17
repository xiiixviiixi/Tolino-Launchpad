.class public Lde/telekom/epub/business/ContentFacade;
.super Ljava/lang/Object;
.source "ContentFacade.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lde/telekom/epub/business/ContentFacade;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/ContentFacade;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAllLocalFiles(Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/util/List;)Lde/telekom/epub/business/CommandCallBean;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Lde/telekom/epub/business/beans/BeanResultDataImport;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 48
    sget-object v0, Lde/telekom/epub/business/ContentFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "addAllLocalFiles"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;

    invoke-direct {v0, p1, p0}, Lde/telekom/epub/business/commands/local/CommandAddAllEdataLocally;-><init>(Ljava/util/List;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;)V

    .line 50
    new-instance p1, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p1, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 51
    invoke-virtual {p1, p0}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 52
    new-instance p0, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p0, p1}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p0
.end method

.method public static addEdataLocallyAsync(Ljava/lang/String;ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 64
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZLde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 66
    new-instance p0, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 67
    invoke-virtual {p0, p3}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 68
    new-instance p1, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p1
.end method

.method public static addEdataLocallyAsyncByService(Ljava/lang/String;ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)",
            "Lde/telekom/epub/business/BusinessCall;"
        }
    .end annotation

    .line 77
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object p3

    .line 78
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1, p2}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 79
    invoke-virtual {p3, v0, p0, p1}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 80
    invoke-virtual {p3}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 81
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static downloadFile(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;Z)Lde/telekom/epub/business/CommandCallBean;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/lang/String;",
            "Z)",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 94
    new-instance v6, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;-><init>(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;Z)V

    .line 95
    new-instance p0, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p0, v6}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 96
    invoke-virtual {p0, p2}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 97
    new-instance p1, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p1
.end method

.method public static downloadFileResumeAble(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;ZZ)Lde/telekom/epub/business/CommandCallBean;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;ZZ)",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 112
    new-instance v6, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;-><init>(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;ZZ)V

    .line 114
    new-instance p0, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p0, v6}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 115
    invoke-virtual {p0, p2}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 116
    new-instance p1, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p1
.end method

.method public static downloadSystemUpdate(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Landroid/content/Context;)Lde/telekom/epub/business/CommandCallBean;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 131
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;-><init>(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Landroid/content/Context;)V

    .line 132
    new-instance p0, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 133
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 134
    new-instance p1, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p1
.end method

.method public static findAllLocalFiles(Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 139
    sget-object v0, Lde/telekom/epub/business/ContentFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "find all local edata"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;-><init>()V

    .line 141
    new-instance v1, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 142
    invoke-virtual {v1, p0}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 143
    new-instance p0, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p0
.end method

.method public static fullfillLocalACSM(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;)Lde/telekom/epub/business/CommandCallBean;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 158
    sget-object v0, Lde/telekom/epub/business/ContentFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "downloadContent"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/business/commands/local/CommandFullfillLocalACSM;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;)V

    .line 160
    new-instance p0, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 161
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 162
    new-instance p1, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p1
.end method

.method public static fullfillLocalAcsm(Ljava/lang/String;ZLde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;)Lde/telekom/epub/business/CommandCallBean;
    .locals 2

    .line 148
    sget-object v0, Lde/telekom/epub/business/ContentFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "downloadContent"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;-><init>(Ljava/lang/String;ZLde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;)V

    .line 150
    new-instance p0, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 151
    check-cast p2, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    invoke-virtual {p0, p2}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 152
    new-instance p1, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p1
.end method

.method public static getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 170
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;-><init>(Ljava/lang/String;Z)V

    .line 171
    new-instance p1, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p1, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 172
    invoke-virtual {p1, p0}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 173
    new-instance p0, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p0, p1}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p0
.end method

.method public static getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lde/telekom/epub/business/CommandCallBean;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/lang/String;",
            "II",
            "Landroid/graphics/Bitmap$Config;",
            ")",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 182
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;

    invoke-direct {v0, p1, p2, p3, p4}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;-><init>(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)V

    .line 183
    new-instance p1, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p1, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 184
    invoke-virtual {p1, p0}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 185
    new-instance p0, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p0, p1}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p0
.end method

.method public static handleDeliverablesWithRemovedContent(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 197
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 198
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandHandleDeliverablesWithRemovedContent;-><init>()V

    const/4 v2, 0x1

    .line 199
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 200
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 201
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static initLanguageContent(ZLjava/util/Locale;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Locale;",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Lde/telekom/epub/business/CommandCallBean;"
        }
    .end annotation

    .line 218
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1, p0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;-><init>(Ljava/util/Locale;ZZ)V

    .line 219
    new-instance p0, Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/executors/CommandExecutor;-><init>(Lde/telekom/epub/business/commands/Command;)V

    .line 220
    invoke-virtual {p0, p2}, Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 221
    new-instance p1, Lde/telekom/epub/business/CommandCallBean;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/CommandCallBean;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;)V

    return-object p1
.end method

.method public static killCall(Lde/telekom/epub/business/CommandCallBean;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 236
    :cond_0
    sget-object v0, Lde/telekom/epub/business/ContentFacade;->LOG_TAG:Ljava/lang/String;

    const-string v1, "call was killed"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    invoke-virtual {p0}, Lde/telekom/epub/business/CommandCallBean;->getCommandExecutor()Lde/telekom/epub/business/executors/CommandExecutor;

    move-result-object p0

    .line 238
    invoke-virtual {p0}, Lde/telekom/epub/business/executors/CommandExecutor;->cleanAndClose()V

    return-void
.end method

.method public static servicekillCall(Lde/telekom/epub/business/BusinessCall;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 247
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/BusinessCall;->getServiceCommand()Lde/telekom/epub/business/commands/ServiceCommand;

    move-result-object p0

    .line 248
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 249
    invoke-virtual {v0, p0}, Lde/telekom/epub/business/service/ServiceHelper;->abort(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-void
.end method

.method public static updateDeliverableCover(Lde/telekom/epub/business/listener/BusinessServiceListener;Lde/telekom/epub/business/beans/BeanDeliverable;ZLandroid/graphics/Bitmap;)Lde/telekom/epub/business/BusinessCall;
    .locals 2

    .line 255
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 257
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;

    invoke-direct {v1, p1, p3, p2}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/graphics/Bitmap;Z)V

    const/4 p1, 0x1

    .line 258
    invoke-virtual {v0, v1, p0, p1}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 259
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 260
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method
