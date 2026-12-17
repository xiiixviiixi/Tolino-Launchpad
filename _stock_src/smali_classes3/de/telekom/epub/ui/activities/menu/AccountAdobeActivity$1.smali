.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateDrm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

.field final synthetic val$drmId:Ljava/lang/String;

.field final synthetic val$drmPassword:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->val$drmId:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->val$drmPassword:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 240
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->val$drmId:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->val$drmPassword:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->activateApp(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 269
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$702(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Z)Z

    .line 270
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
