.class public Lde/telekom/epub/debug/EnvironmentConstants;
.super Ljava/lang/Object;
.source "EnvironmentConstants.java"


# static fields
.field public static final APPPROPERTIES_LEVEL_1:I = 0x0

.field public static final APPPROPERTIES_LEVEL_2:I = 0x1

.field public static final APPPROPERTIES_LEVEL_3:I = 0x2

.field public static final APPPROPERTIES_LEVEL_4:I = 0x3

.field public static final BUILD_TYPE_ENG:Ljava/lang/String; = "eng"

.field public static final BUILD_TYPE_USER:Ljava/lang/String; = "user"

.field public static final BUILD_TYPE_USER_DEBUG:Ljava/lang/String; = "user-debug"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultEnvironment()I
    .locals 5

    .line 41
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x188de

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_1

    const v2, 0x1d2651d1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "user-debug"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_3

    if-eq v0, v4, :cond_3

    goto :goto_2

    :cond_3
    const/4 v3, 0x2

    :goto_2
    return v3
.end method

.method public static isADebugEnv()Z
    .locals 2

    .line 97
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsAppproperties()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsAppproperties()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method static synthetic lambda$requestNewResellerConfigObs$0(Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 90
    new-instance p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>()V

    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->execute()V

    const/4 p0, 0x1

    .line 91
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static requestNewResellerConfig(Z)V
    .locals 1

    .line 55
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->reInstance()V

    if-nez p0, :cond_1

    .line 58
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSelectedResellerId()I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetResellerTimestamp()V

    .line 63
    new-instance p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>()V

    .line 64
    new-instance v0, Lde/telekom/epub/debug/EnvironmentConstants$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/EnvironmentConstants$1;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;)V

    .line 75
    invoke-virtual {v0}, Lde/telekom/epub/debug/EnvironmentConstants$1;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static requestNewResellerConfigObs(Z)Lio/reactivex/rxjava3/core/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 80
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->reInstance()V

    if-nez p0, :cond_1

    .line 83
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSelectedResellerId()I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 87
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetResellerTimestamp()V

    .line 88
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/debug/-$$Lambda$EnvironmentConstants$ZVEomTMhlLWQx9WSl4s5XcswltI;->INSTANCE:Lde/telekom/epub/debug/-$$Lambda$EnvironmentConstants$ZVEomTMhlLWQx9WSl4s5XcswltI;

    .line 89
    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 84
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method
