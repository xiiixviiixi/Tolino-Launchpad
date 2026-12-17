.class final Lde/telekom/epub/utils/Utils$2;
.super Ljava/lang/Object;
.source "Utils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$bottom:I

.field final synthetic val$left:I

.field final synthetic val$parentView:Landroid/view/View;

.field final synthetic val$right:I

.field final synthetic val$top:I

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;IIIILandroid/view/View;)V
    .locals 0

    .line 865
    iput-object p1, p0, Lde/telekom/epub/utils/Utils$2;->val$view:Landroid/view/View;

    iput p2, p0, Lde/telekom/epub/utils/Utils$2;->val$left:I

    iput p3, p0, Lde/telekom/epub/utils/Utils$2;->val$bottom:I

    iput p4, p0, Lde/telekom/epub/utils/Utils$2;->val$top:I

    iput p5, p0, Lde/telekom/epub/utils/Utils$2;->val$right:I

    iput-object p6, p0, Lde/telekom/epub/utils/Utils$2;->val$parentView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 869
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 870
    iget-object v1, p0, Lde/telekom/epub/utils/Utils$2;->val$view:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    .line 871
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lde/telekom/epub/utils/Utils$2;->val$left:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 872
    iget v1, v0, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x0

    if-gez v1, :cond_0

    .line 873
    iput v2, v0, Landroid/graphics/Rect;->left:I

    .line 875
    :cond_0
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v3, p0, Lde/telekom/epub/utils/Utils$2;->val$bottom:I

    add-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 876
    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget v3, p0, Lde/telekom/epub/utils/Utils$2;->val$top:I

    sub-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 877
    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-gez v1, :cond_1

    .line 878
    iput v2, v0, Landroid/graphics/Rect;->top:I

    .line 880
    :cond_1
    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v2, p0, Lde/telekom/epub/utils/Utils$2;->val$right:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 881
    new-instance v1, Landroid/view/TouchDelegate;

    iget-object v2, p0, Lde/telekom/epub/utils/Utils$2;->val$view:Landroid/view/View;

    invoke-direct {v1, v0, v2}, Landroid/view/TouchDelegate;-><init>(Landroid/graphics/Rect;Landroid/view/View;)V

    .line 882
    iget-object v0, p0, Lde/telekom/epub/utils/Utils$2;->val$parentView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTouchDelegate(Landroid/view/TouchDelegate;)V

    return-void
.end method
