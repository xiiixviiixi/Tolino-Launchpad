.class public Lde/telekom/epub/persistence/CorruptContentManager;
.super Ljava/lang/Object;
.source "CorruptContentManager.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/persistence/CorruptContentManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/persistence/CorruptContentManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static put(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/CorruptContentErrorType;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/TraceContentSeverityType;)V
    .locals 3

    .line 39
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, ""

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    const-string v2, "deliverableId"

    .line 40
    invoke-virtual {v0, v2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move-object p1, v1

    :goto_1
    const-string p0, "deliverableTitle"

    .line 41
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p2}, Lde/telekom/epub/business/types/CorruptContentErrorType;->toInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "errorCode"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p0, "errorDetails"

    .line 43
    invoke-virtual {v0, p0, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "errorText"

    .line 44
    invoke-virtual {v0, p0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-virtual {p5}, Lde/telekom/epub/business/types/TraceContentSeverityType;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "severity"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "anid"

    const-string p1, "x"

    .line 46
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "timestamp"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 p0, 0x0

    .line 48
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "data"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 50
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    .line 51
    invoke-virtual {p0, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insertCorruptContent(Landroid/content/ContentValues;)J

    return-void
.end method

.method public static putCorruptDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/CorruptContentErrorType;Lde/telekom/epub/business/types/TraceContentSeverityType;Ljava/lang/String;)V
    .locals 7

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 71
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz p3, :cond_1

    .line 73
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, "#"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    const-string p3, "deliverableId="

    .line 75
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, "+title="

    .line 76
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "+authors="

    .line 77
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 78
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, "+purchaseDate="

    .line 79
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPurchaseDate()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string p3, "+publishingDate="

    .line 80
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublicationDate()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string p3, "+isEncrypted="

    .line 81
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result p3

    if-nez p3, :cond_3

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p3, 0x1

    :goto_1
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    const-string p3, "+adobeDrmInfo="

    .line 82
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p3, "+isOnleihe="

    .line 83
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    const-string p3, "+resellers="

    .line 84
    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getResellersHandshakeString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 86
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 87
    invoke-virtual {p1}, Lde/telekom/epub/business/types/CorruptContentErrorType;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v3, p1

    move-object v6, p2

    .line 86
    invoke-static/range {v1 .. v6}, Lde/telekom/epub/persistence/CorruptContentManager;->put(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/CorruptContentErrorType;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/TraceContentSeverityType;)V

    return-void

    .line 66
    :cond_4
    :goto_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 67
    sget-object p0, Lde/telekom/epub/persistence/CorruptContentManager;->TAG:Ljava/lang/String;

    const-string p1, "parameters missing. not reporting corrupt content."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return-void
.end method

.method public static putCover(Ljava/lang/String;)V
    .locals 6

    .line 98
    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->CoverUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v5, Lde/telekom/epub/business/types/TraceContentSeverityType;->WARNING:Lde/telekom/epub/business/types/TraceContentSeverityType;

    const-string v0, ""

    const-string v1, ""

    const-string v3, "failed fetching cover"

    move-object v4, p0

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/persistence/CorruptContentManager;->put(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/CorruptContentErrorType;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/TraceContentSeverityType;)V

    return-void
.end method

.method public static putDecryption(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 110
    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->DecryptionError:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v1, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lde/telekom/epub/persistence/CorruptContentManager;->putCorruptDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/CorruptContentErrorType;Lde/telekom/epub/business/types/TraceContentSeverityType;Ljava/lang/String;)V

    return-void
.end method

.method public static putEpubUndisplayable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V
    .locals 2

    .line 122
    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->EpubUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v1, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-static {p0, v0, v1, p1}, Lde/telekom/epub/persistence/CorruptContentManager;->putCorruptDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/CorruptContentErrorType;Lde/telekom/epub/business/types/TraceContentSeverityType;Ljava/lang/String;)V

    return-void
.end method

.method public static putImproperClosing(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V
    .locals 2

    .line 137
    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->ImproperClosingOfLastOpenedPublication:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v1, Lde/telekom/epub/business/types/TraceContentSeverityType;->WARNING:Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-static {p0, v0, v1, p1}, Lde/telekom/epub/persistence/CorruptContentManager;->putCorruptDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/CorruptContentErrorType;Lde/telekom/epub/business/types/TraceContentSeverityType;Ljava/lang/String;)V

    return-void
.end method

.method public static putImproperClosing(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 152
    invoke-static {p0}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    .line 153
    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->ImproperClosingOfLastOpenedPublication:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v1, Lde/telekom/epub/business/types/TraceContentSeverityType;->WARNING:Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-static {p0, v0, v1, p1}, Lde/telekom/epub/persistence/CorruptContentManager;->putCorruptDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/CorruptContentErrorType;Lde/telekom/epub/business/types/TraceContentSeverityType;Ljava/lang/String;)V

    return-void
.end method

.method public static putInvalidCdpLink(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    .line 167
    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->InvalidCdpLink:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->InvalidCdpLink:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 168
    invoke-virtual {v0}, Lde/telekom/epub/business/types/CorruptContentErrorType;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " corrupt: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    const-string v0, ""

    const-string v1, ""

    .line 167
    invoke-static/range {v0 .. v5}, Lde/telekom/epub/persistence/CorruptContentManager;->put(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/CorruptContentErrorType;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/TraceContentSeverityType;)V

    return-void
.end method

.method public static putMisc(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/TraceContentSeverityType;)V
    .locals 6

    .line 185
    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->Misc:Lde/telekom/epub/business/types/CorruptContentErrorType;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/persistence/CorruptContentManager;->put(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/CorruptContentErrorType;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/TraceContentSeverityType;)V

    return-void
.end method

.method public static putOutOfMemory(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 197
    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->OutOfMemory:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v1, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lde/telekom/epub/persistence/CorruptContentManager;->putCorruptDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/CorruptContentErrorType;Lde/telekom/epub/business/types/TraceContentSeverityType;Ljava/lang/String;)V

    return-void
.end method

.method public static putPdfUndisplayable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V
    .locals 2

    .line 209
    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->PdfUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    sget-object v1, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-static {p0, v0, v1, p1}, Lde/telekom/epub/persistence/CorruptContentManager;->putCorruptDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/CorruptContentErrorType;Lde/telekom/epub/business/types/TraceContentSeverityType;Ljava/lang/String;)V

    return-void
.end method
