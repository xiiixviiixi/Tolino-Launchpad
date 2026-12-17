.class public Lde/telekom/epub/reader/ReaderOpeningActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "ReaderOpeningActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;
    }
.end annotation


# static fields
.field public static final CANCELED_ERROR_MESSAGE:Ljava/lang/String; = "CANCELED_ERROR_MESSAGE"

.field public static final FINISHED_READING_REQUEST_CODE:I = 0x14684c

.field private static final INTENT_EXTRA_PK_DELIVERABLE:Ljava/lang/String; = "PK_DELIVERABLE_TO_LOAD"

.field private static final INVALID_PK_DELIVERABLE:J = -0x1L


# instance fields
.field private isExternalLaunch:Z

.field private pkDeliverable:J

.field private readerDlg:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->isExternalLaunch:Z

    return-void
.end method

.method static synthetic access$002(Lde/telekom/epub/reader/ReaderOpeningActivity;J)J
    .locals 0

    .line 36
    iput-wide p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->pkDeliverable:J

    return-wide p1
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/ReaderOpeningActivity;)Landroid/app/Dialog;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->readerDlg:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/reader/ReaderOpeningActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->readerDlg:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Z)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->finishedAskingRegardingLcpLites(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Z)V

    return-void
.end method

.method private static askCustomerRegardingLcpLites(Landroid/content/Context;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V
    .locals 2

    .line 243
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f0f01a0

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const p0, 0x7f0b008c

    .line 244
    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setContentView(I)V

    const p0, 0x7f080161

    .line 245
    invoke-virtual {v0, p0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance v1, Lde/telekom/epub/reader/ReaderOpeningActivity$4;

    invoke-direct {v1, p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity$4;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Landroid/app/Dialog;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p0, 0x7f080162

    .line 252
    invoke-virtual {v0, p0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance v1, Lde/telekom/epub/reader/ReaderOpeningActivity$5;

    invoke-direct {v1, p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity$5;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Landroid/app/Dialog;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    new-instance p0, Lde/telekom/epub/reader/ReaderOpeningActivity$6;

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity$6;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Landroid/app/Dialog;)V

    const p1, 0x7f080163

    .line 266
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f08017f

    .line 267
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static finishedAskingRegardingLcpLites(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Z)V
    .locals 1

    .line 272
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;->done(Ljava/lang/Boolean;)V

    .line 273
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefOpenLcpWithLites(Z)V

    .line 274
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLcpLitesAsked(Z)V

    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 5

    if-eqz p1, :cond_1

    const-string v0, "PK_DELIVERABLE_TO_LOAD"

    .line 65
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-wide/16 v1, -0x1

    .line 66
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 68
    iput-boolean p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->isExternalLaunch:Z

    .line 69
    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method private handleOpeningError(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x1

    const v1, 0x7f0e0210

    if-nez p1, :cond_0

    .line 160
    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 163
    :cond_0
    new-instance v2, Lde/telekom/epub/lcp/LcpErrorHandler;

    new-instance v3, Lde/telekom/epub/reader/ReaderOpeningActivity$2;

    invoke-direct {v3, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$2;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;)V

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    const-string v3, "ErrorOpeningLicenseExpired"

    .line 174
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 175
    iget-wide v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->pkDeliverable:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-virtual {v2, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleIsExpiredError(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    :cond_1
    const-string v3, "LcpLicenseStatusErrorRevoked"

    .line 176
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 177
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Revoked:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-wide v3, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->pkDeliverable:J

    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v2, p1, v0, v1}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    goto :goto_0

    :cond_2
    const-string v3, "ErrorOpeningContentProviderCertificateRevoked"

    .line 178
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 179
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->RevokedProvider:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-wide v3, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->pkDeliverable:J

    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v2, p1, v0, v1}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    goto :goto_0

    .line 181
    :cond_3
    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private static isLcp(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 238
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-eq v1, v2, :cond_1

    .line 239
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isLcplOrLcpEpub(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static launchReader(Landroid/content/Context;J)V
    .locals 2

    .line 59
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "PK_DELIVERABLE_TO_LOAD"

    .line 60
    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 61
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static launchReaderClearStack(Landroid/content/Context;J)V
    .locals 2

    .line 52
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "PK_DELIVERABLE_TO_LOAD"

    .line 53
    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const p1, 0x10008000

    .line 54
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 55
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static shouldOpenWithLites(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V
    .locals 3

    .line 188
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLcpLitesAsked()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->isLcp(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    invoke-static {p0, p2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->askCustomerRegardingLcpLites(Landroid/content/Context;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V

    return-void

    .line 193
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefOpenLcpWithLites()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->isLcp(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 194
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p2, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;->done(Ljava/lang/Boolean;)V

    return-void

    .line 196
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefOpenNonLcpWithLites()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->isLcp(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 197
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result p0

    if-eq p0, v1, :cond_2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-eq p0, v0, :cond_2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-eq p0, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p2, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;->done(Ljava/lang/Boolean;)V

    return-void

    .line 199
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isKoboDrmTengOnlyActive()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 200
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p2, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;->done(Ljava/lang/Boolean;)V

    return-void

    .line 203
    :cond_4
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v1, :cond_5

    const-string v0, "opening lcpl without lites but using enhanced download for it"

    new-array v1, v2, [Ljava/lang/Object;

    .line 204
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 205
    new-instance v0, Lde/telekom/epub/reader/ReaderOpeningActivity$3;

    invoke-direct {v0, p2, p1, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$3;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V

    invoke-static {p0, p1, v0}, Lde/telekom/epub/reader/OpenReaderHandler;->getOpeningIntent(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V

    goto :goto_1

    .line 223
    :cond_5
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p2, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;->done(Ljava/lang/Boolean;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 230
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception p0

    .line 226
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 227
    const-class p1, Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "IO exception getting deliverable!"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    invoke-interface {p2, p0}, Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;->failed(Ljava/lang/Exception;)V

    :goto_1
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    const v0, 0x14684c

    if-ne p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    const-string v0, "documentInfo"

    .line 141
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/DocumentInfo;

    .line 142
    iget-wide v1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->pkDeliverable:J

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/OpenReaderHandler;->onCloseBook(Lde/telekom/epub/reader/model/DocumentInfo;J)V

    .line 143
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showCloseBookMetrics(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    if-eqz p3, :cond_1

    const-string v0, "CANCELED_ERROR_MESSAGE"

    .line 146
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 147
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->handleOpeningError(Ljava/lang/String;)V

    .line 152
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 153
    iget-boolean p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->isExternalLaunch:Z

    if-eqz p1, :cond_2

    .line 154
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->finish()V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 47
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->handleIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 133
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 134
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;->readerDlg:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method

.method public openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 79
    :try_start_0
    new-instance v0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity$1;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-static {p0, p1, v0}, Lde/telekom/epub/reader/OpenReaderHandler;->getOpeningIntent(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 126
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 127
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public startReader(JLandroid/app/Activity;Z)V
    .locals 8

    const-wide/16 v0, -0x1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 284
    invoke-virtual {p3}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 285
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p4, v0

    const-string p1, "Unable to open deliverable in reader: It doesn\'t exist in database, deliveralbId: %s"

    invoke-static {p1, p4}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 286
    invoke-static {p3}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDeliverableNotAvailableErrorDialog(Landroid/app/Activity;)Landroid/app/Dialog;

    move-result-object p1

    .line 287
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void

    .line 290
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_2

    .line 291
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 294
    :cond_1
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    new-instance v7, Lde/telekom/epub/reader/ReaderOpeningActivity$7;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/reader/ReaderOpeningActivity$7;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;JLandroid/app/Activity;Z)V

    invoke-static {p3, v0, v7}, Lde/telekom/epub/reader/ReaderOpeningActivity;->shouldOpenWithLites(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V

    goto :goto_1

    .line 292
    :cond_2
    :goto_0
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :goto_1
    return-void
.end method

.method public startReader(Ljava/lang/String;Landroid/app/Activity;Z)V
    .locals 2

    .line 279
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->getPkDeliverable(Ljava/lang/String;)J

    move-result-wide v0

    .line 280
    invoke-virtual {p0, v0, v1, p2, p3}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startReader(JLandroid/app/Activity;Z)V

    return-void
.end method
