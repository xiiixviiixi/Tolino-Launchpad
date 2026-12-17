.class Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;
.super Ljava/lang/Object;
.source "ProductDetailViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->setabstractView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V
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

    .line 406
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 409
    new-instance p1, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$300(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAbstract()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p1}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;->show()V

    return-void
.end method
