.class public Lde/telekom/epub/business/commands/login/CommandLoginWithAuthorisationCode;
.super Ljava/lang/Object;
.source "CommandLoginWithAuthorisationCode.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# instance fields
.field private final authorisationCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lde/telekom/epub/business/commands/login/CommandLoginWithAuthorisationCode;->authorisationCode:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 37
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 38
    iget-object v1, p0, Lde/telekom/epub/business/commands/login/CommandLoginWithAuthorisationCode;->authorisationCode:Ljava/lang/String;

    .line 39
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getClientId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getScope()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlAccessToken()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    invoke-static {v1, v2, v3, v0, v4}, Lde/telekom/epub/business/rxnet/RxManager;->loginWithAuthorizationCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 40
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 41
    iget-object v2, p0, Lde/telekom/epub/business/commands/login/CommandLoginWithAuthorisationCode;->authorisationCode:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 42
    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getExpiresIn()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v4

    const-string v0, "oauth -> loginWithAuthorisationCode: %s, accessToken expires in %d seconds"

    .line 41
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 51
    const-class v0, Lde/telekom/epub/business/commands/login/CommandLoginWithAuthorisationCode;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
