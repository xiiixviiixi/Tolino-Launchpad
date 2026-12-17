.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->initCommenViews()V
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

    .line 406
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 410
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v2

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;)V

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    move v1, v2

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
