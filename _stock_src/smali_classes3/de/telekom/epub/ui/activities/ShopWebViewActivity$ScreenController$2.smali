.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->refreshScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 169
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->getRootViewId()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    .line 171
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1102(Lde/telekom/epub/ui/activities/ShopWebViewActivity;J)J

    :cond_0
    return-void
.end method
