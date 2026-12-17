.class Lde/telekom/epub/application/EpubApplicationInitializer$1;
.super Ljava/lang/Object;
.source "EpubApplicationInitializer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EpubApplicationInitializer;->initAsync(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/EpubApplicationInitializer;Landroid/content/Context;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    iput-object p2, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 105
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lde/telekom/epub/application/EpubApplicationInitializer$1$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/application/EpubApplicationInitializer$1$1;-><init>(Lde/telekom/epub/application/EpubApplicationInitializer$1;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 151
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 152
    iget-object v2, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-static {v2}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$100(Lde/telekom/epub/application/EpubApplicationInitializer;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 154
    :try_start_0
    iget-object v3, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-static {v3}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$100(Lde/telekom/epub/application/EpubApplicationInitializer;)Ljava/lang/Object;

    move-result-object v3

    const-wide/16 v4, 0x2710

    invoke-virtual {v3, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_2

    :catch_0
    move-exception v3

    .line 156
    :try_start_1
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "premature interruption on wait for storage. sd card might not be ready yet!"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 158
    :goto_0
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 159
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 160
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "internal storage ready. waited: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 163
    invoke-static {v0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    .line 166
    invoke-static {}, Lde/telekom/epub/ui/utils/CssManager;->getInstance()Lde/telekom/epub/ui/utils/CssManager;

    .line 169
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAssetsIfNecessary()V

    .line 171
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-static {v1}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$200(Lde/telekom/epub/application/EpubApplicationInitializer;)V

    .line 174
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->createDeviceXmlFileAsync(Landroid/content/Context;)V

    .line 176
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 177
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    const/4 v2, 0x0

    .line 178
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 179
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "auto_time"

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 180
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsAutoTime(Z)V

    .line 183
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/SlideshowActivity;->areThereSlidesToShow()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lde/telekom/epub/ui/PosMode/DemoMode;->isActive()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 184
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->lockPatternUtilCls_clearLock(Landroid/content/Context;)V

    .line 185
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "screen_off_timeout"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 190
    :cond_1
    :try_start_2
    new-instance v1, Lde/telekom/epub/business/beans/BeanResultDataImport;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanResultDataImport;-><init>()V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/types/FontType;->importFonts(ZLde/telekom/epub/business/beans/BeanResultDataImport;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    const-string v2, "debug"

    .line 192
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "app initialization, error on font import: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 196
    invoke-static {}, Lde/telekom/epub/utils/CTMUtil;->init()V

    .line 197
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsAutoColor()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 198
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    invoke-static {}, Lde/telekom/epub/utils/CTMUtil;->getAutoColorTemperature()I

    move-result v2

    invoke-static {v1, v2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightTemperature(Landroid/content/Context;I)V

    .line 202
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/Globals;->refreshReadium2ssEnabled()V

    .line 204
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "persist.sys.gamma_correction"

    const-string v2, "1"

    .line 205
    invoke-static {v1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_set(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 207
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "dropbox_max_files"

    const-string v3, "1"

    .line 208
    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 210
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->setNightMode(Z)V

    .line 213
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "initialized"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-static {v1, v0}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$302(Lde/telekom/epub/application/EpubApplicationInitializer;Z)Z

    .line 215
    iget-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-virtual {v0}, Lde/telekom/epub/application/EpubApplicationInitializer;->notifyListeners()V

    return-void

    .line 158
    :goto_2
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method
