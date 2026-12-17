.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$OnStartHandshakeClickListener;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnStartHandshakeClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 286
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$OnStartHandshakeClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V
    .locals 0

    .line 286
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$OnStartHandshakeClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$OnStartHandshakeClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;

    const/4 p1, 0x0

    invoke-direct {v4, v0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
