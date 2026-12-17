.class Lde/telekom/epub/skoti/webview/SkotiScreenController$1;
.super Ljava/lang/Object;
.source "SkotiScreenController.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/webview/SkotiScreenController;->lambda$syncInventorySkoti$2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/webview/SkotiScreenController;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/webview/SkotiScreenController;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController$1;->this$0:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "skoti -> JS-Sync error!!!"

    .line 66
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> JS-Sync successful!"

    .line 71
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 72
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/utils/RxBus$EventSyncSkoti;

    invoke-direct {v1}, Lde/telekom/epub/utils/RxBus$EventSyncSkoti;-><init>()V

    .line 73
    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    return-void
.end method
