.class public Lde/telekom/epub/utils/reflection/ProxyPowerManagerFactory;
.super Ljava/lang/Object;
.source "ProxyPowerManagerFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lde/telekom/epub/utils/reflection/ProxyPowerManager;
    .locals 2

    .line 10
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 11
    new-instance v1, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;

    invoke-direct {v1, v0}, Lde/telekom/epub/utils/reflection/ProxyPowerManagerKitKat;-><init>(Landroid/content/Context;)V

    return-object v1
.end method
