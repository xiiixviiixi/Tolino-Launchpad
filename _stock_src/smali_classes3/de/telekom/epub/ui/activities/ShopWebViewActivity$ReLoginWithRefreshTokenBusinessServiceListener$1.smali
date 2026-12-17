.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$1;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V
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

    .line 115
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 118
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const-class v2, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    const/4 v2, 0x0

    .line 119
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 120
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
