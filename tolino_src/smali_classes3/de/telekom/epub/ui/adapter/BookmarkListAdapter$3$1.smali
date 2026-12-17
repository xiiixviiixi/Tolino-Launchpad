.class Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3$1;
.super Ljava/lang/Object;
.source "BookmarkListAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3$1;->this$1:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 283
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3$1;->this$1:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;

    iget-object p2, p2, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$200(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3$1;->this$1:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;

    iget-object v0, v0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->val$comment:Lde/telekom/epub/business/beans/BeanComment;

    invoke-interface {p2, v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;->onDeleteComment(Lde/telekom/epub/business/beans/BeanComment;)V

    .line 284
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
