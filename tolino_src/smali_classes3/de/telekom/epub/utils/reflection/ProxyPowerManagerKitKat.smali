.class Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;
.super Ljava/lang/Object;
.source "ProxyPowerManagerKitKat.java"

# interfaces
.implements Lde/telekom/epub/utils/reflection/ProxyPowerManager;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mPowerManager:Landroid/os/PowerManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const-class v0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "power"

    .line 19
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    return-void
.end method

.method private setFrontLightState(Z)V
    .locals 4

    .line 70
    iget-object v0, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    .line 71
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setFrontLightState"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 74
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, p1

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 76
    sget-object v0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->TAG:Ljava/lang/String;

    const-string v1, "Error calling PowerManager.setFrontLightState"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public disableFrontlight()V
    .locals 1

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, v0}, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->setFrontLightState(Z)V

    return-void
.end method

.method public enableFrontlight(Landroid/content/ContentResolver;)V
    .locals 0

    const/4 p1, 0x1

    .line 55
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->setFrontLightState(Z)V

    return-void
.end method

.method public getQuickPostFBState()I
    .locals 1

    const/4 v0, -0x2

    return v0
.end method

.method public isAvailable()Z
    .locals 1

    .line 24
    iget-object v0, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setBacklightBrightness(I)V
    .locals 4

    .line 29
    iget-object v0, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    .line 30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setBacklightBrightness"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 33
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 35
    sget-object v0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->TAG:Ljava/lang/String;

    const-string v1, "Error calling PowerManager.setBacklightBrightness"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public setFrontlightBrightnessColor(I)V
    .locals 6

    .line 42
    iget-object v0, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setFrontlightBrightnessColor"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 46
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->mPowerManager:Landroid/os/PowerManager;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v2, 0xa

    :cond_0
    div-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v4

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 48
    sget-object v0, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;->TAG:Ljava/lang/String;

    const-string v1, "Error calling PowerManager.setFrontlightBrightnessColor"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method
