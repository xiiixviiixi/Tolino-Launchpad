.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$202(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$302(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z

    .line 132
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    const-string v2, "about:blank"

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;)V

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    .line 135
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearCache(Z)V

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$500(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$402(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    .line 137
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "onCallFinished() urlToCallAfterReStart = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$600(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return-void
.end method
