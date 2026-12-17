.class Lde/telekom/epub/ui/activities/BasicViewerActivity$19;
.super Landroid/os/AsyncTask;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->onPause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 2602
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$19;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2602
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$19;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 2606
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 2608
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$19;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/utils/wifi/WifiHandler;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->removeWiFiMessage(Lde/telekom/epub/utils/wifi/WifiHandler;)V

    const/4 p1, 0x0

    return-object p1
.end method
