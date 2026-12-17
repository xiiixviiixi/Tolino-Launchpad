.class Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;
.super Ljava/lang/Object;
.source "AuthorsListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

.field final synthetic val$author:Lde/telekom/epub/business/beans/BeanAuthor;

.field final synthetic val$viewHolder:Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;Lde/telekom/epub/business/beans/BeanAuthor;Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$author:Lde/telekom/epub/business/beans/BeanAuthor;

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 186
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$500(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 187
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 188
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 190
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 193
    :cond_1
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$600(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v0

    const-string v2, "com.telekom.epub.application.EXTRA_PK_AUTHOR"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->isAggregatedAuthor()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->val$author:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const-string v1, "com.telekom.epub.application.EXTRA_PK_AUTHORS_AGGREGATED"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 198
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$600(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
