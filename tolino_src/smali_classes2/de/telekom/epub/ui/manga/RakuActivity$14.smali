.class Lde/telekom/epub/ui/manga/RakuActivity$14;
.super Landroid/content/BroadcastReceiver;
.source "RakuActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->registerStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 2

    .line 344
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 347
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$800(Lde/telekom/epub/ui/manga/RakuActivity;)V

    .line 348
    if-nez p2, :cond_9

    const/4 p1, 0x0

    goto :goto_d

    :cond_9
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 349
    :goto_d
    const-string p2, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1d

    .line 350
    const-string p2, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    .line 351
    :cond_1d
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$14;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/RakuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V

    .line 353
    :cond_26
    return-void
.end method
