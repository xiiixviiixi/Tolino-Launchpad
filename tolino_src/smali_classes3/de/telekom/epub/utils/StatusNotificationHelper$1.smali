.class final Lde/telekom/epub/utils/StatusNotificationHelper$1;
.super Ljava/lang/Object;
.source "StatusNotificationHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/StatusNotificationHelper;->cancelNotificationAfterSeconds(Landroid/app/Activity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$notificationId:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0

    .line 60
    iput-object p1, p0, Lde/telekom/epub/utils/StatusNotificationHelper$1;->val$activity:Landroid/app/Activity;

    iput p2, p0, Lde/telekom/epub/utils/StatusNotificationHelper$1;->val$notificationId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 63
    iget-object v0, p0, Lde/telekom/epub/utils/StatusNotificationHelper$1;->val$activity:Landroid/app/Activity;

    iget v1, p0, Lde/telekom/epub/utils/StatusNotificationHelper$1;->val$notificationId:I

    invoke-static {v0, v1}, Lde/telekom/epub/utils/StatusNotificationHelper;->cancelNotification(Landroid/app/Activity;I)V

    return-void
.end method
