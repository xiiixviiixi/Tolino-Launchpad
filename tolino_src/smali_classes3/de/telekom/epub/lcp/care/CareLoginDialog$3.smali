.class Lde/telekom/epub/lcp/care/CareLoginDialog$3;
.super Ljava/lang/Object;
.source "CareLoginDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/CareLoginDialog;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/CareLoginDialog;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 85
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$100(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/app/Activity;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v4, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;-><init>(Lde/telekom/epub/lcp/care/CareLoginDialog$3;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/BaseActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
