.class Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DownloadDeliverableListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 2

    .line 233
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener$1;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 2

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener$2;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
