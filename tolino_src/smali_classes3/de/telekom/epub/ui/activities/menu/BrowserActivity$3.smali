.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;
.super Ljava/lang/Thread;
.source "BrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field noRuns:I

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 1394
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1401
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;->noRuns:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;->noRuns:I

    const/16 v2, 0xb4

    if-ge v0, v2, :cond_1

    .line 1402
    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->isWalledGardenConnection()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1403
    sput-boolean v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isDuringWalledGardenLogin:Z

    .line 1404
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->finish()V

    :cond_0
    const-wide/16 v0, 0x3e8

    .line 1407
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1409
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 1412
    :cond_1
    sput-boolean v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isDuringWalledGardenLogin:Z

    return-void
.end method
