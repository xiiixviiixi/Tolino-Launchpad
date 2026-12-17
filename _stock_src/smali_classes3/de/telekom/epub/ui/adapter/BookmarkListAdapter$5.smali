.class Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;
.super Ljava/lang/Object;
.source "BookmarkListAdapter.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getDogearView(Lde/telekom/epub/business/beans/BeanDogear;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

.field final synthetic val$name:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Landroid/widget/TextView;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;->val$name:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 4

    .line 350
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;->val$name:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    .line 351
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;->val$name:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    .line 352
    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 353
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$300(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f09002d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 355
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;->val$name:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 357
    invoke-virtual {v0}, Landroid/text/Layout;->getLineCount()I

    move-result v3

    .line 358
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v0

    .line 359
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 360
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, -0x4

    const/4 v3, 0x0

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "...\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 361
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;->val$name:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
