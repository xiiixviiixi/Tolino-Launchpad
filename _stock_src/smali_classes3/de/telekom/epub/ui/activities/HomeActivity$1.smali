.class Lde/telekom/epub/ui/activities/HomeActivity$1;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity;->checkAppUpdateAvailability()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 506
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$1;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 3

    .line 510
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$1;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2}, Lde/telekom/epub/ui/utils/UpdateUtils;->checkForUpdate(Lde/telekom/epub/ui/activities/BaseActivity;ZZZ)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    return-void
.end method
