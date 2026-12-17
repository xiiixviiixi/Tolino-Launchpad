.class Lde/telekom/epub/ui/activities/ContentActivity$OnInitAndLoginButtonAction;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnInitAndLoginButtonAction"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnInitAndLoginButtonAction;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 10

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnInitAndLoginButtonAction;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ContentActivity;->showProgressDialog(ZZ)V

    .line 310
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ContentActivity$OnInitAndLoginButtonAction;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    new-instance v7, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;

    const/4 v0, 0x0

    invoke-direct {v7, v3, v0}, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {v3 .. v9}, Lde/telekom/epub/ui/activities/ContentActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
