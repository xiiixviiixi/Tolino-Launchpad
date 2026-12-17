.class Lde/telekom/epub/ui/activities/BasicContentActivity$13;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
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

    .line 1372
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 1376
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startReturn()V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 1381
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
