.class Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;
.super Ljava/lang/Object;
.source "BookmarkListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$comment:Lde/telekom/epub/business/beans/BeanComment;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;->val$comment:Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 310
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$400(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 311
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$400(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;->val$comment:Lde/telekom/epub/business/beans/BeanComment;

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;->requestCommentChange(Lde/telekom/epub/business/beans/BeanComment;)V

    :cond_0
    return-void
.end method
