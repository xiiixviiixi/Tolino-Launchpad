.class public Lde/telekom/epub/utils/StatusNotificationHelper;
.super Ljava/lang/Object;
.source "StatusNotificationHelper.java"


# static fields
.field public static final NOTIFICATION_ID_SYNC:I = 0x1

.field public static final NOTIFICATION_ID_UPDATE:I = 0x2

.field private static cancelHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/StatusNotificationHelper;->cancelHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelNotification(Landroid/app/Activity;I)V
    .locals 1

    const-string v0, "notification"

    .line 45
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 46
    invoke-virtual {p0, p1}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method public static cancelNotificationAfterSeconds(Landroid/app/Activity;I)V
    .locals 2

    .line 60
    sget-object v0, Lde/telekom/epub/utils/StatusNotificationHelper;->cancelHandler:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/utils/StatusNotificationHelper$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/utils/StatusNotificationHelper$1;-><init>(Landroid/app/Activity;I)V

    const-wide/16 p0, 0x7530

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static statusNotify(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;
    .locals 4

    .line 84
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    .line 85
    invoke-static {p4, v1, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 86
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {p4}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v1, p0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 88
    invoke-virtual {p0, p1}, Landroidx/core/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 89
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroidx/core/app/NotificationCompat$Builder;->setWhen(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 90
    invoke-virtual {p0, p2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 91
    invoke-virtual {p0, p3}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 92
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    .line 93
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 94
    invoke-virtual {v1, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 96
    :cond_0
    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string p1, "notification"

    .line 99
    invoke-virtual {p4, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 100
    invoke-virtual {p1, p5, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-object p0
.end method

.method public static statusNotifyWithinSeconds(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;
    .locals 0

    .line 121
    invoke-static/range {p0 .. p5}, Lde/telekom/epub/utils/StatusNotificationHelper;->statusNotify(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    move-result-object p0

    .line 123
    invoke-static {p4, p5}, Lde/telekom/epub/utils/StatusNotificationHelper;->cancelNotificationAfterSeconds(Landroid/app/Activity;I)V

    return-object p0
.end method
