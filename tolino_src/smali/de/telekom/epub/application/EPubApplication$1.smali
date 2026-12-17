.class Lde/telekom/epub/application/EPubApplication$1;
.super Ljava/lang/Object;
.source "EPubApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EPubApplication;->receiverSDCardRefresh(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/EPubApplication;

.field final synthetic val$applicationPreferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field final synthetic val$pm:Landroid/os/PowerManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/EPubApplication;Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/os/PowerManager;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication$1;->this$0:Lde/telekom/epub/application/EPubApplication;

    iput-object p2, p0, Lde/telekom/epub/application/EPubApplication$1;->val$applicationPreferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    iput-object p3, p0, Lde/telekom/epub/application/EPubApplication$1;->val$pm:Landroid/os/PowerManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 436
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$1;->val$applicationPreferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->refreshLastOTAMillis()V

    .line 438
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string/jumbo v1, "sh"

    const-string v2, "-c"

    const-string v3, "mkdir /sdcard/otacheck; echo \'--update_package=/cache/update2.zip\' > /sdcard/otacheck/command; sync; sync"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 440
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 443
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$1;->val$pm:Landroid/os/PowerManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    return-void
.end method
