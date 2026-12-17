.class Lde/telekom/epub/ui/activities/SearchActivity$7;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity;->initTabLocalSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 723
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$7;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 727
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$7;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$2300(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/adapter/SearchListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanSearchResult;

    .line 728
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getDeliverablePrimaryKey()J

    move-result-wide p3

    invoke-static {p3, p4}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    .line 729
    iget-object p3, p0, Lde/telekom/epub/ui/activities/SearchActivity$7;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    iput-object p1, p3, Lde/telekom/epub/ui/activities/SearchActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 730
    iget-object p3, p0, Lde/telekom/epub/ui/activities/SearchActivity$7;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    iget-object p3, p3, Lde/telekom/epub/ui/activities/SearchActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast p3, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-virtual {p3, p1, p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    const/4 p1, 0x1

    return p1
.end method
