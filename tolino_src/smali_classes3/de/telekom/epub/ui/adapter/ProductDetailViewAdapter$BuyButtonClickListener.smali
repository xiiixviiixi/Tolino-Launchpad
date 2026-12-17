.class Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;
.super Ljava/lang/Object;
.source "ProductDetailViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BuyButtonClickListener"
.end annotation


# instance fields
.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 60
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$000(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->startShopForPurchase(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
