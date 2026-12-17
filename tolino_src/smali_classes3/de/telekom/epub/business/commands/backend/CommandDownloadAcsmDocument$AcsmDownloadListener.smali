.class Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;
.super Ljava/lang/Object;
.source "CommandDownloadAcsmDocument.java"

# interfaces
.implements Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AcsmDownloadListener"
.end annotation


# instance fields
.field private final acsmFile:Ljava/io/File;

.field private gotError:Z

.field final synthetic this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;Ljava/io/File;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->gotError:Z

    .line 40
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->acsmFile:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public onWorkflowDocumentWritten(Ljava/lang/String;)V
    .locals 2

    .line 46
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "download of acsm file complete"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$100(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->setEncodedUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onWorkflowDone(Ljava/lang/String;Z)V
    .locals 3

    .line 55
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflow done -  workflow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " | success: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p2, :cond_1

    .line 59
    iget-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->gotError:Z

    if-nez p1, :cond_1

    .line 77
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-static {p1}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$200(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 78
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->acsmFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-nez p1, :cond_1

    .line 79
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "file "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->acsmFile:Ljava/io/File;

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " could not be deleted"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 79
    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$302(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;Z)Z

    return-void
.end method

.method public onWorkflowError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 91
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowError -  workflow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " | error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->gotError:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 96
    iput-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->gotError:Z

    .line 97
    invoke-static {p1, p2}, Lde/telekom/epub/utils/UtilsAcsmErrors;->detectAcsmError(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p1

    .line 99
    iget-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-static {p2}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$100(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    move-result-object p2

    invoke-virtual {p2, p1}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->setAcsmErrorType(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V

    .line 101
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-static {p1, v1}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$302(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;Z)Z

    return-void
.end method

.method public onWorkflowFollowUpURL(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 108
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowFollowUpURL( "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onWorkflowProgress(Ljava/lang/String;Ljava/lang/String;D)V
    .locals 10

    .line 117
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloading acsm file title: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " workflow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  progress: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$400(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v0, "DWS_WRITE_WITH_LICENSE"

    .line 122
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 124
    iget-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-static {p2}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$400(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    move-result-object v0

    const-wide v1, 0x408f400000000000L    # 1000.0

    mul-double v2, p3, v1

    const-wide v4, 0x408f400000000000L    # 1000.0

    move-object v1, p1

    invoke-interface/range {v0 .. v5}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;->onDownloadAcsmProgress(Ljava/lang/String;DD)V

    goto :goto_0

    :cond_1
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    double-to-int p2, p3

    .line 130
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    int-to-double v2, p2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    .line 131
    iget-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$AcsmDownloadListener;->this$0:Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;

    invoke-static {p2}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;->access$400(Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument;)Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;

    move-result-object v4

    move-object v5, p1

    move-wide v6, p3

    invoke-interface/range {v4 .. v9}, Lde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;->onDownloadAcsmProgress(Ljava/lang/String;DD)V

    :cond_2
    :goto_0
    return-void
.end method
