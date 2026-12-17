.class final Lde/telekom/epub/debug/BatteryLogger$1;
.super Landroid/content/BroadcastReceiver;
.source "BatteryLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/BatteryLogger;->getRegisterScreenOnOffReceiver(Landroid/app/Activity;)Landroid/content/BroadcastReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lde/telekom/epub/debug/BatteryLogger$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 156
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 157
    iget-object p2, p0, Lde/telekom/epub/debug/BatteryLogger$1;->val$activity:Landroid/app/Activity;

    invoke-static {p2, p1}, Lde/telekom/epub/debug/BatteryLogger;->write(Landroid/app/Activity;Z)V

    return-void
.end method
