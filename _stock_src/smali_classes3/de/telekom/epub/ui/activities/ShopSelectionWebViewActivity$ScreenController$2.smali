.class Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$2;
.super Ljava/lang/Object;
.source "ShopSelectionWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->refreshScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->getRootViewId()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    return-void
.end method
