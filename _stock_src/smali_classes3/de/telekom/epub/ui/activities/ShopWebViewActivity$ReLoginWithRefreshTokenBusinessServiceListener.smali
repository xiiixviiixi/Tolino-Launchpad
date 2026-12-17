.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReLoginWithRefreshTokenBusinessServiceListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;)V
    .locals 0

    .line 111
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$1;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
