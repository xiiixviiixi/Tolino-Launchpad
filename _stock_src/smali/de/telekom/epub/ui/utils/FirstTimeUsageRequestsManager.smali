.class public Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;
    }
.end annotation


# static fields
.field private static instance:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager; = null

.field public static isAppActivated:Z = false


# instance fields
.field private countryOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCountryFtu;",
            ">;"
        }
    .end annotation
.end field

.field private lastSelectedCountryCode:Ljava/lang/String;

.field private lastSelectedResellerId:I

.field private final requestListenerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;",
            ">;"
        }
    .end annotation
.end field

.field private resellerOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->countryOptions:Ljava/util/List;

    .line 87
    iput-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    .line 88
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    .line 94
    iput-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->lastSelectedCountryCode:Ljava/lang/String;

    const/4 v0, -0x1

    .line 96
    iput v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->lastSelectedResellerId:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->countryOptions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->countryOptions:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    return-object p1
.end method

.method private areCountriesCachedAndValid()Z
    .locals 1

    .line 112
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->countryOptions:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private areResellerCachedAndValid(Ljava/lang/String;)Z
    .locals 1

    .line 117
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->lastSelectedCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static declared-synchronized getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;
    .locals 2

    const-class v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->instance:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    if-nez v1, :cond_0

    .line 67
    new-instance v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-direct {v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;-><init>()V

    sput-object v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->instance:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    .line 69
    :cond_0
    sget-object v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->instance:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private requestCountryOptions(Ljava/util/Locale;)V
    .locals 3

    .line 146
    new-instance v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;-><init>(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)V

    .line 183
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v1

    .line 184
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;

    invoke-direct {v2, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;-><init>(Ljava/util/Locale;Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;)V

    const/4 p1, 0x1

    .line 185
    invoke-virtual {v1, v2, v0, p1}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 186
    invoke-virtual {v1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method private requestResellerConfig()V
    .locals 1

    .line 192
    new-instance v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$2;-><init>(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getResellerConfiguration(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method private requestResellerOptions(Lde/telekom/epub/business/beans/BeanCountryFtu;)V
    .locals 3

    .line 223
    new-instance v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;-><init>(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)V

    .line 262
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v1

    .line 263
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;

    invoke-direct {v2, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;-><init>(Lde/telekom/epub/business/beans/BeanCountryFtu;Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;)V

    const/4 p1, 0x1

    .line 265
    invoke-virtual {v1, v2, v0, p1}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 266
    invoke-virtual {v1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method public static resetResellerConfig()V
    .locals 2

    const/4 v0, 0x0

    .line 74
    sput-boolean v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    .line 75
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetResellerTimestamp()V

    .line 76
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefResellerConfigurationJSON()V

    .line 79
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->initResellerConfiguration(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 81
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public addRequestListener(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;)V
    .locals 1

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public areResellerOptionsAvailable()Z
    .locals 1

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public clearRequestListener()V
    .locals 1

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getCountryOptions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCountryFtu;",
            ">;"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->countryOptions:Ljava/util/List;

    return-object v0
.end method

.method public getResellerOptions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    return-object v0
.end method

.method public selectCountry(Lde/telekom/epub/business/beans/BeanCountryFtu;)V
    .locals 3

    .line 282
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 283
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCountryFtu;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 282
    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefCountrySelection(Ljava/lang/String;)V

    .line 284
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCountryFtu;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->areResellerCachedAndValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 286
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 287
    invoke-interface {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onMoreThanOneResellerOptionsAvailable()V

    goto :goto_0

    :cond_0
    return-void

    .line 290
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 291
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 292
    invoke-interface {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuRequestsFinished()V

    goto :goto_1

    :cond_2
    return-void

    :cond_3
    const/4 v0, -0x1

    .line 298
    iput v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->lastSelectedResellerId:I

    const/4 v0, 0x0

    .line 299
    iput-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resellerOptions:Ljava/util/List;

    .line 300
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resetResellerConfig()V

    .line 301
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCountryFtu;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->lastSelectedCountryCode:Ljava/lang/String;

    .line 302
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestResellerOptions(Lde/telekom/epub/business/beans/BeanCountryFtu;)V

    return-void
.end method

.method public selectLanguage(Ljava/util/Locale;)V
    .locals 2

    .line 313
    invoke-direct {p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->areCountriesCachedAndValid()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 314
    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getCountryOptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 315
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 316
    invoke-interface {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onMoreThanOneCountryOptionsAvailable()V

    goto :goto_0

    :cond_0
    return-void

    .line 319
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->areResellerOptionsAvailable()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getResellerOptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_3

    .line 320
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 321
    invoke-interface {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onMoreThanOneResellerOptionsAvailable()V

    goto :goto_1

    :cond_2
    return-void

    .line 324
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 325
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 326
    invoke-interface {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuRequestsFinished()V

    goto :goto_2

    :cond_4
    return-void

    :cond_5
    const/4 v0, 0x0

    .line 331
    iput-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->countryOptions:Ljava/util/List;

    .line 332
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestCountryOptions(Ljava/util/Locale;)V

    return-void
.end method

.method public selectReseller(II)V
    .locals 3

    .line 346
    iget v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->lastSelectedResellerId:I

    const/4 v1, 0x1

    if-ne v0, p1, :cond_1

    .line 347
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 348
    sput-boolean v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    .line 349
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 350
    invoke-interface {p2}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuRequestsFinished()V

    goto :goto_0

    :cond_0
    return-void

    .line 355
    :cond_1
    iput p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->lastSelectedResellerId:I

    .line 357
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resetResellerConfig()V

    .line 358
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSelectedResellerId(I)V

    .line 361
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 362
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;

    invoke-direct {v2, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;-><init>(II)V

    const/4 p1, 0x0

    .line 364
    invoke-virtual {v0, v2, p1, v1}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 365
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 366
    invoke-direct {p0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestResellerConfig()V

    return-void
.end method
