.class Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;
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
    name = "StartReaderButtonClickListener"
.end annotation


# instance fields
.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 74
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$100(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 75
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$000(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->openContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 78
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    new-instance v0, Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$300(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/skoti/library/SkotiPresenter;-><init>(Landroid/content/Context;Z)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$202(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/skoti/library/SkotiPresenter;)Lde/telekom/epub/skoti/library/SkotiPresenter;

    .line 79
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->this$0:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->access$200(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Lde/telekom/epub/skoti/library/SkotiPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->checkValidityOpenBook(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :goto_0
    return-void
.end method
