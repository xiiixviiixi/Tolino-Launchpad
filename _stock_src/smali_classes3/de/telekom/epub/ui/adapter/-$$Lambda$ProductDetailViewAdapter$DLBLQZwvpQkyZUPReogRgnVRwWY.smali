.class public final synthetic Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

.field public final synthetic f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

.field public final synthetic f$2:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;->f$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;->f$2:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;->f$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v2, p0, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;->f$2:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;

    invoke-virtual {v0, v1, v2, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->lambda$getView$0$ProductDetailViewAdapter(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;Landroid/view/View;)V

    return-void
.end method
