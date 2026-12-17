.class Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$4;
.super Ljava/lang/Object;
.source "EPubApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverScreenshot(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;)V
    .locals 0

    .line 362
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$4;->this$1:Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 366
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$4;->this$1:Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lde/telekom/epub/ui/utils/ScreenshotUtil;->handleFramebufferScreenshot(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 368
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
