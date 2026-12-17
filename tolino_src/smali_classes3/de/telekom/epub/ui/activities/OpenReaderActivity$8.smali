.class Lde/telekom/epub/ui/activities/OpenReaderActivity$8;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

.field final synthetic val$intent1:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Landroid/content/Intent;)V
    .locals 0

    .line 962
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;->val$intent1:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 2

    .line 965
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;->val$intent1:Landroid/content/Intent;

    if-eqz v0, :cond_0

    .line 966
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 968
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 973
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
