.class Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;
.super Ljava/lang/Object;
.source "BookmarkListAdapter.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getCommentView(Lde/telekom/epub/business/beans/BeanComment;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

.field final synthetic val$markerLineCount:I

.field final synthetic val$markerText:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Landroid/widget/TextView;I)V
    .locals 0

    .line 245
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->val$markerText:Landroid/widget/TextView;

    iput p3, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->val$markerLineCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 5

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->val$markerText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 250
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 251
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->val$markerText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 253
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->val$markerText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 255
    invoke-virtual {v1}, Landroid/text/Layout;->getLineCount()I

    move-result v3

    .line 256
    iget v4, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->val$markerLineCount:I

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 258
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_2

    if-nez v1, :cond_1

    const-string v0, "..."

    goto :goto_1

    .line 262
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, v1, -0x4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "...\""

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 264
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;->val$markerText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method
