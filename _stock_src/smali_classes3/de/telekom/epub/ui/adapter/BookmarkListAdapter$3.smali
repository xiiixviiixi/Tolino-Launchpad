.class Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;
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

    .line 274
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->val$comment:Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 13

    .line 278
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$200(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 279
    new-instance v7, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3$1;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3$1;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;)V

    .line 289
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$300(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/content/Context;

    move-result-object v0

    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    .line 290
    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$300(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e00e0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    .line 291
    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$300(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/content/Context;

    move-result-object p1

    const v2, 0x7f0e00df

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    .line 292
    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$300(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/content/Context;

    move-result-object p1

    const v5, 0x7f0e0087

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;->this$0:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    .line 293
    invoke-static {p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->access$300(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/content/Context;

    move-result-object p1

    const v6, 0x7f0e0180

    invoke-virtual {p1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 289
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 295
    move-object v0, p1

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessageGravity(I)V

    .line 296
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
