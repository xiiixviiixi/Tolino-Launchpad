.class public Lde/telekom/epub/lcp/LCPDeviceIDManager;
.super Ljava/lang/Object;
.source "LCPDeviceIDManager.java"

# interfaces
.implements Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;


# instance fields
.field private final PREF_KEY_DEVICE_ID:Ljava/lang/String;

.field private final PREF_KEY_DEVICE_ID_CHECK:Ljava/lang/String;

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "READIUM_LCP_LSD_DEVICE_ID"

    .line 15
    iput-object v0, p0, Lde/telekom/epub/lcp/LCPDeviceIDManager;->PREF_KEY_DEVICE_ID:Ljava/lang/String;

    const-string v0, "READIUM_LCP_LSD_DEVICE_ID_CHECK_"

    .line 16
    iput-object v0, p0, Lde/telekom/epub/lcp/LCPDeviceIDManager;->PREF_KEY_DEVICE_ID_CHECK:Ljava/lang/String;

    .line 19
    iput-object p1, p0, Lde/telekom/epub/lcp/LCPDeviceIDManager;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public checkDeviceID(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "READIUM_LCP_LSD_DEVICE_ID_CHECK_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 51
    iget-object v0, p0, Lde/telekom/epub/lcp/LCPDeviceIDManager;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 52
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDeviceID()Ljava/lang/String;
    .locals 3

    .line 29
    iget-object v0, p0, Lde/telekom/epub/lcp/LCPDeviceIDManager;->context:Landroid/content/Context;

    const-string v1, "READIUM_LCP_LSD_DEVICE_ID"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v2, 0x0

    .line 30
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 34
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v2

    .line 36
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 37
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 38
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-object v2
.end method

.method public getDeviceNAME()Ljava/lang/String;
    .locals 1

    .line 24
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public recordDeviceID(Ljava/lang/String;)V
    .locals 2

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "READIUM_LCP_LSD_DEVICE_ID_CHECK_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 61
    iget-object v0, p0, Lde/telekom/epub/lcp/LCPDeviceIDManager;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 62
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 64
    invoke-virtual {p0}, Lde/telekom/epub/lcp/LCPDeviceIDManager;->getDeviceID()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 67
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
