.class Lde/telekom/epub/ui/adapter/SearchListAdapter$2;
.super Ljava/lang/Object;
.source "SearchListAdapter.java"

# interfaces
.implements Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/SearchListAdapter;->handleOpen(Lde/telekom/epub/business/beans/BeanSearchResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

.field final synthetic val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/Boolean;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 163
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 164
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->access$600(Lde/telekom/epub/ui/adapter/SearchListAdapter;)Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanSearchResult;->getDeliverablePrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;->onOpenReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 166
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->access$700(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V

    :goto_0
    return-void
.end method

.method public done(Ljava/lang/Boolean;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 172
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->access$700(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V

    return-void
.end method

.method public failed(Ljava/lang/Exception;)V
    .locals 1

    .line 177
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;->val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->access$700(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V

    return-void
.end method
