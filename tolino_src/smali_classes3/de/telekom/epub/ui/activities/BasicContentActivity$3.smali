.class Lde/telekom/epub/ui/activities/BasicContentActivity$3;
.super Lde/telekom/epub/business/listener/BusinessProgressListener;
.source "BasicContentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->deleteContent(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 303
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 304
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity$3;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 315
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity$3;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 2

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$3$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$3$1;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity$3;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
