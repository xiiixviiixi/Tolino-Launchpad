.class Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$4;
.super Ljava/lang/Object;
.source "ShopSelectionWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->showUncancelableProgressDialog()V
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

    .line 115
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$4;->this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 119
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$4;->this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->showProgressDialog(ZZ)V

    return-void
.end method
