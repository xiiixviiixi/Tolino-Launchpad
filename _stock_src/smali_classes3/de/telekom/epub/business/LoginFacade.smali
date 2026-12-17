.class public Lde/telekom/epub/business/LoginFacade;
.super Ljava/lang/Object;
.source "LoginFacade.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/business/LoginFacade;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/LoginFacade;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loginWithAuthorisationCode(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 2

    .line 39
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 40
    new-instance v1, Lde/telekom/epub/business/commands/login/CommandLoginWithAuthorisationCode;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/login/CommandLoginWithAuthorisationCode;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 42
    invoke-virtual {v0, v1, p1, p0}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 43
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 45
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static logout(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 2

    .line 59
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    sget-object v0, Lde/telekom/epub/business/LoginFacade;->TAG:Ljava/lang/String;

    const-string v1, "ContentFacade.logout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 64
    new-instance v1, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/commands/login/CommandLogout;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 66
    invoke-virtual {v0, v1, p1, p0}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 67
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 69
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method

.method public static reLoginWithRefreshToken(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 3

    .line 74
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 75
    new-instance v1, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    const/4 v2, 0x1

    .line 77
    invoke-virtual {v0, v1, p0, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 78
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 80
    new-instance p0, Lde/telekom/epub/business/BusinessCall;

    invoke-direct {p0, v1}, Lde/telekom/epub/business/BusinessCall;-><init>(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-object p0
.end method
