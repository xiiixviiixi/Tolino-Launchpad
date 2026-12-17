.class Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuOnPagingViewItemLongClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V
    .locals 0

    .line 213
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 217
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 218
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onItemLongClick("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AuthorsActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->isSelectionMode()Z

    move-result p1

    if-nez p1, :cond_2

    .line 221
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->hideProgressDialog()V

    .line 223
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 224
    iget-object p3, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget-object p3, p3, Lde/telekom/epub/ui/activities/AuthorsActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast p3, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-virtual {p3, p1, p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->showContextMenuForAuthor(Lde/telekom/epub/business/beans/BeanAuthor;Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 226
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuOnPagingViewItemLongClickListener;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const p2, 0x7f0e00ce

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/AuthorsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
