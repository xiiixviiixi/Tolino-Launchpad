.class Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/MenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WifiReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V
    .locals 0

    .line 189
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 193
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$300(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WifiReceiver begin onReceive: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, "android.net.wifi.STATE_CHANGE"

    .line 197
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 198
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    const-string v0, "networkInfo"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/NetworkInfo;

    .line 199
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object p2

    .line 198
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1900(Lde/telekom/epub/ui/activities/menu/MenuActivity;Landroid/net/NetworkInfo$DetailedState;)V

    :cond_1
    return-void
.end method
