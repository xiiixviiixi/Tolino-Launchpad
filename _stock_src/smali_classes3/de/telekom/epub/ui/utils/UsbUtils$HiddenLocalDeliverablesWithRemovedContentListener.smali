.class public Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;
.super Ljava/lang/Object;
.source "UsbUtils.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/UsbUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HiddenLocalDeliverablesWithRemovedContentListener"
.end annotation


# instance fields
.field private final additionalAction:Ljava/lang/Runnable;

.field private final runActionOnlyOnSuccess:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 54
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;-><init>(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Runnable;Z)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;->additionalAction:Ljava/lang/Runnable;

    .line 61
    iput-boolean p2, p0, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;->runActionOnlyOnSuccess:Z

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    .line 67
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 68
    iget-boolean p1, p0, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;->runActionOnlyOnSuccess:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;->additionalAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 69
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;->additionalAction:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    .line 78
    sput-boolean v0, Lde/telekom/epub/ui/utils/UsbUtils;->HASNEWBOOKTOIMPORT:Z

    goto :goto_0

    .line 80
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_DATA_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 81
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
