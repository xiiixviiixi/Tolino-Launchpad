.class Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$3;
.super Ljava/lang/Object;
.source "ShopSelectionWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->showProgressDialog()V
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

    .line 102
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$3;->this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$3;->this$1:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->showProgressDialog(ZZ)V

    return-void
.end method
