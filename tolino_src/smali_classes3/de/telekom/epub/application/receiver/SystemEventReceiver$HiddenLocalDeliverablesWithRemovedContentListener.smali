.class Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;
.super Ljava/lang/Object;
.source "SystemEventReceiver.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/application/receiver/SystemEventReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HiddenLocalDeliverablesWithRemovedContentListener"
.end annotation


# instance fields
.field private final additionalAction:Ljava/lang/Runnable;

.field private final runActionOnlyOnSuccess:Z

.field final synthetic this$0:Lde/telekom/epub/application/receiver/SystemEventReceiver;


# direct methods
.method public constructor <init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 56
    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;-><init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;Ljava/lang/Runnable;Z)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;->this$0:Lde/telekom/epub/application/receiver/SystemEventReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p2, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;->additionalAction:Ljava/lang/Runnable;

    .line 63
    iput-boolean p3, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;->runActionOnlyOnSuccess:Z

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    .line 69
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 70
    iget-boolean p1, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;->runActionOnlyOnSuccess:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;->additionalAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 71
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 78
    iget-object v0, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;->additionalAction:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 79
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 81
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_DATA_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 82
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
