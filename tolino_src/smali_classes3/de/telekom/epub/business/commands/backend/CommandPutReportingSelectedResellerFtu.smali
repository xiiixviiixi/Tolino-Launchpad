.class public Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;
.super Ljava/lang/Object;
.source "CommandPutReportingSelectedResellerFtu.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private promotedResellerId:I

.field private selectedResellerId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->selectedResellerId:I

    .line 36
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->promotedResellerId:I

    .line 41
    iput p1, p0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->selectedResellerId:I

    .line 42
    iput p2, p0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->promotedResellerId:I

    return-void
.end method

.method private executeBackendCall(Ljava/lang/String;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendServerException;,
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 76
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;-><init>(Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$1;)V

    .line 77
    iget v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->selectedResellerId:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;->resellerId:Ljava/lang/String;

    .line 78
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;->hardwareId:Ljava/lang/String;

    .line 79
    iget v1, p0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->promotedResellerId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 80
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;->promoShopId:Ljava/lang/String;

    .line 84
    :cond_0
    invoke-static {p2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p2

    .line 85
    invoke-interface {p2, p1, v0}, Lde/telekom/epub/business/rxnet/ApiInterface;->post(Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 86
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 87
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lretrofit2/Response;

    .line 88
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p2

    .line 89
    invoke-static {p1}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 90
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string p2, "response status: %s"

    invoke-static {p2, v1}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "response: %s"

    .line 91
    invoke-static {p1, p2}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 59
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 61
    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->selectedResellerId:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Skipped selected and promoted resellerId due to invalid Ids"

    .line 62
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 67
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFirstTimeUsageReportingSelectedResellerUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 69
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 70
    invoke-static {v2, v1, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v1

    .line 71
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->executeBackendCall(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 113
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
