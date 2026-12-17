.class public Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendFailedAcsmFullfillmentException.java"


# instance fields
.field private acsmError:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;


# direct methods
.method public constructor <init>(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    .line 17
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;->acsmError:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-void
.end method


# virtual methods
.method public getAcsmError()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 1

    .line 22
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;->acsmError:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;->acsmError:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-nez v0, :cond_0

    .line 32
    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_DEFAULT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;->acsmError:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 34
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;->acsmError:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-virtual {v0}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->getDialogMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
