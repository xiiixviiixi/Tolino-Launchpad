.class Lde/telekom/epub/ui/activities/ProductDetailActivity$1;
.super Ljava/lang/Object;
.source "ProductDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ProductDetailActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setNewDeliverableId(I)V
    .locals 3

    .line 212
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$1100(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$1100(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getProductDetailViewAdapter()Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    move-result-object v0

    .line 215
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$000(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->setSkoti(Z)V

    if-eqz v0, :cond_3

    .line 217
    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->getCount()I

    move-result v1

    if-le p1, v1, :cond_0

    move p1, v1

    :cond_0
    const/4 v1, 0x1

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    :cond_1
    sub-int/2addr p1, v1

    .line 224
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_2

    .line 226
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$702(Lde/telekom/epub/ui/activities/ProductDetailActivity;J)J

    goto :goto_0

    .line 228
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->this$0:Lde/telekom/epub/ui/activities/ProductDetailActivity;

    const-wide/16 v0, -0x1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->access$702(Lde/telekom/epub/ui/activities/ProductDetailActivity;J)J

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 0

    .line 195
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->setNewDeliverableId(I)V

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 0

    .line 201
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->setNewDeliverableId(I)V

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 0

    .line 207
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;->setNewDeliverableId(I)V

    return-void
.end method
