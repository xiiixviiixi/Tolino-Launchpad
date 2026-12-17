.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8$1;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;)V
    .locals 0

    .line 412
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 416
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 422
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
