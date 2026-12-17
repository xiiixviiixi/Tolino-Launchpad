.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$1;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->hideNavigationHeader()V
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

    .line 153
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$1;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 156
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$1;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
