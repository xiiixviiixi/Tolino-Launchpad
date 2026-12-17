.class Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$3;
.super Ljava/lang/Object;
.source "ProductDetailViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->setSharingView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 440
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$3;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 443
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$300(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$3;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lde/telekom/epub/familysharing/FamilySharing;->unShare(Landroid/content/Context;J)V

    return-void
.end method
