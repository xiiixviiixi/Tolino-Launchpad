.class Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DocumentErrorEventListener"
.end annotation


# instance fields
.field private alreadyFinished:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 260
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->alreadyFinished:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 258
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public isForceClosingDocumentDialogAlreadyShown()Z
    .locals 1

    .line 265
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->alreadyFinished:Z

    return v0
.end method

.method public onErrorOccured(Ljava/lang/String;)V
    .locals 10

    .line 272
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->alreadyFinished:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "NATIVE ERROR: %s"

    .line 275
    invoke-static {v3, v1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v1, "W_"

    .line 278
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, "W_PKG_ARTIFICIAL_PAGE_BREAKS"

    .line 279
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v1, "W_PKG_BKMK_INVALID"

    .line 281
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    :cond_2
    const-string v1, "W_ADEPT_CORE_FINGERPRINT_MISMATCH"

    .line 284
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    :cond_3
    const-string v1, "W_CSS_PARSE_ERROR"

    .line 287
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-void

    :cond_4
    const-string v1, "W_PKG_ENTRY_NOT_FOUND"

    .line 289
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    return-void

    :cond_5
    const-string v1, "W_ADEPT_CORE_WRONG_DEVICE"

    .line 291
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-void

    :cond_6
    const-string v1, "W_CSS_UNSUPPORTED"

    .line 293
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    return-void

    :cond_7
    const-string v1, "W_PKG_MISSING_ELEMENT"

    .line 295
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    :cond_8
    const-string v1, "W_LYT_BAD_PROPERTY"

    .line 297
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    const-string v1, "W_PKG_XML_PARSE_ERROR"

    .line 299
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    return-void

    :cond_a
    const-string v1, "W_PKG_ERROR_IN_SUBDOC"

    .line 301
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    :cond_b
    const-string v1, "W_PDF_T3_DOC_EXCEPTION"

    .line 303
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    return-void

    :cond_c
    const-string v1, "W_PKG_BAD_LOCATION"

    .line 305
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    :cond_d
    const-string v1, "W_PKG_COMPRESSED_SIZE_TOO_BIG"

    .line 307
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    return-void

    :cond_e
    const-string v1, "W_PKG_MISSING_ATTR"

    .line 309
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    return-void

    :cond_f
    const-string v1, "E_"

    .line 312
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, "E_PKG_BAD_REF"

    .line 313
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    return-void

    :cond_10
    const-string v1, "E_PKG_XML_PARSE_ERROR"

    .line 315
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    return-void

    :cond_11
    const-string v1, "E_PKG_ENCRYPTION_XML_NO_RESOURCE"

    .line 317
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    return-void

    :cond_12
    const-string v1, "E_PKG_IMAGE_TOO_LARGE"

    .line 319
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-void

    :cond_13
    const-string v1, "E_PDF_T3_RENDERING_EVENT"

    .line 321
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    return-void

    :cond_14
    const-string v1, "E_PDF_T3_DOC_EXCEPTION"

    .line 323
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    return-void

    :cond_15
    const-string v1, "E_T3R_T3_EXCEPTION"

    .line 325
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    return-void

    :cond_16
    const-string v1, "E_PDF_T3_INTERNAL_EXCEPTION"

    .line 327
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    return-void

    :cond_17
    const-string v1, "M_PDF_T3_RENDERING_EVENT"

    .line 332
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    return-void

    :cond_18
    const-string v1, "M_PDF_UNSUPOORTED_FEATURES_DETECTED"

    .line 335
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    return-void

    :cond_19
    const-string v1, "F_PDF_T3_DOC_EXCEPTION"

    .line 338
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    return-void

    :cond_1a
    const-string v1, "hyph_"

    .line 342
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return-void

    :cond_1b
    const-string v1, "removeHighlight"

    .line 346
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    return-void

    :cond_1c
    const-string v1, "addHighlight"

    .line 349
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    return-void

    :cond_1d
    const-string v1, "Invalid bookmark"

    .line 352
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1e

    return-void

    .line 363
    :cond_1e
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->alreadyFinished:Z

    .line 364
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-boolean v0, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToRmsdkErrorCode:Z

    .line 365
    invoke-static {p1}, Lde/telekom/epub/utils/UtilsAcsmErrors;->isAdobeDrmError(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 366
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-boolean v0, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToAdobeDrmError:Z

    .line 367
    invoke-static {p1}, Lde/telekom/epub/utils/UtilsAcsmErrors;->detectAcsmError(Ljava/lang/String;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p1

    .line 368
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$402(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 369
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 404
    :cond_1f
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v1, :cond_22

    .line 405
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RMSDK error: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 406
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p1

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v1, :cond_20

    goto :goto_0

    :cond_20
    const/4 v0, 0x0

    .line 407
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v4

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 408
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v5

    if-eqz v0, :cond_21

    sget-object p1, Lde/telekom/epub/business/types/CorruptContentErrorType;->EpubUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    goto :goto_1

    :cond_21
    sget-object p1, Lde/telekom/epub/business/types/CorruptContentErrorType;->PdfUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    :goto_1
    move-object v6, p1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 409
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->toStringVerbose()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    .line 407
    invoke-static/range {v4 .. v9}, Lde/telekom/epub/persistence/CorruptContentManager;->put(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/CorruptContentErrorType;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/types/TraceContentSeverityType;)V

    .line 412
    :cond_22
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$2;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_2
    return-void
.end method
