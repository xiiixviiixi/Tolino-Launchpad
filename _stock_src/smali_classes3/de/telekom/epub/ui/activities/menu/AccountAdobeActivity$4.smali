.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$4;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->deactivateDrm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 336
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 340
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->deactivateApp()V

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    .line 343
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->hideProgressDialog()V

    return-void
.end method
