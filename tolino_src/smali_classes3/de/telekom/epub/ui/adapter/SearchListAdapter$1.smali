.class Lde/telekom/epub/ui/adapter/SearchListAdapter$1;
.super Ljava/lang/Object;
.source "SearchListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/SearchListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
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

    .line 143
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$1;->val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 147
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$1;->val$searchResult:Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->access$500(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V

    return-void
.end method
