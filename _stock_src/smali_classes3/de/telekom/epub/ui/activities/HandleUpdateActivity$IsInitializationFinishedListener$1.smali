.class Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener$1;
.super Ljava/lang/Object;
.source "HandleUpdateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;->onInitialized()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;)V
    .locals 0

    .line 670
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener$1;->this$1:Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 674
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HandleUpdateAsyncTask started!"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    new-instance v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener$1;->this$1:Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;-><init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Lde/telekom/epub/ui/activities/HandleUpdateActivity$1;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 676
    invoke-static {}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HandleUpdateAsyncTask finished!"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
