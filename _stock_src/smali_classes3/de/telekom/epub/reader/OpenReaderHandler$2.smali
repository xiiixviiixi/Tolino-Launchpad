.class final Lde/telekom/epub/reader/OpenReaderHandler$2;
.super Ljava/lang/Object;
.source "OpenReaderHandler.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/OpenReaderHandler;->getCheckLicenseHandler(Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$lcpErrorHandler:Lde/telekom/epub/lcp/LcpErrorHandler;

.field final synthetic val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Lde/telekom/epub/lcp/LcpErrorHandler;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p2, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    iput-object p4, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$lcpErrorHandler:Lde/telekom/epub/lcp/LcpErrorHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private dispose()V
    .locals 1

    .line 184
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->disposableLcp:Lio/reactivex/rxjava3/disposables/Disposable;

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->disposableLcp:Lio/reactivex/rxjava3/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 185
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->disposableLcp:Lio/reactivex/rxjava3/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancelled()V
    .locals 4

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> cancelled()"

    .line 151
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 152
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$lcpErrorHandler:Lde/telekom/epub/lcp/LcpErrorHandler;

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Cancelled:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v3, "LcpLicenseStatusErrorCancelled"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    .line 153
    invoke-direct {p0}, Lde/telekom/epub/reader/OpenReaderHandler$2;->dispose()V

    return-void
.end method

.method public checkFailed()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "lcp status -> checkFailed()"

    .line 179
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 180
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/reader/OpenReaderHandler$2;->ok(ZLjava/lang/String;)V

    return-void
.end method

.method public expired()V
    .locals 4

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> expired()"

    .line 172
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 173
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$lcpErrorHandler:Lde/telekom/epub/lcp/LcpErrorHandler;

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Expired:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v3, "ErrorOpeningLicenseExpired"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    .line 174
    invoke-direct {p0}, Lde/telekom/epub/reader/OpenReaderHandler$2;->dispose()V

    return-void
.end method

.method public ok(ZLjava/lang/String;)V
    .locals 4

    :try_start_0
    const-string v0, "lcp status -> ok()    registration needed: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 134
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 136
    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->registerDevice(Ljava/lang/String;)V

    .line 138
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isLcplFile(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 139
    iget-object p1, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$context:Landroid/content/Context;

    iget-object p2, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    invoke-static {p1, p2, v0}, Lde/telekom/epub/reader/OpenReaderHandler;->access$000(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V

    goto :goto_0

    .line 141
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    iget-object p2, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    invoke-static {p2, v0, v1}, Lde/telekom/epub/reader/OpenReaderHandler;->access$100(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)Landroid/content/Intent;

    move-result-object p2

    invoke-interface {p1, p2}, Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;->onAcquire(Landroid/content/Intent;)V

    .line 143
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/reader/OpenReaderHandler$2;->dispose()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 145
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public ready(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "lcp status -> ready()"

    .line 126
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->registerDevice(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/reader/OpenReaderHandler$2;->ok(ZLjava/lang/String;)V

    return-void
.end method

.method public returned()V
    .locals 4

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> returned()"

    .line 158
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 159
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$lcpErrorHandler:Lde/telekom/epub/lcp/LcpErrorHandler;

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Returned:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v3, "LcpLicenseStatusErrorReturned"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    .line 160
    invoke-direct {p0}, Lde/telekom/epub/reader/OpenReaderHandler$2;->dispose()V

    return-void
.end method

.method public revoked()V
    .locals 4

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp status -> revoked()"

    .line 165
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 166
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$lcpErrorHandler:Lde/telekom/epub/lcp/LcpErrorHandler;

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Revoked:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/reader/OpenReaderHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v3, "LcpLicenseStatusErrorRevoked"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    .line 167
    invoke-direct {p0}, Lde/telekom/epub/reader/OpenReaderHandler$2;->dispose()V

    return-void
.end method
