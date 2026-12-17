.class Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;
.super Ljava/lang/Object;
.source "ControllerSearchResultReadium.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->visit(Landroid/util/Pair;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

.field final synthetic val$searchResult:Landroid/util/Pair;


# direct methods
.method constructor <init>(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;Landroid/util/Pair;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->this$0:Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

    iput-object p2, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->val$searchResult:Landroid/util/Pair;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 39
    iget-object v0, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->this$0:Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

    iget-object v1, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->val$searchResult:Landroid/util/Pair;

    invoke-static {v0, v1}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->access$000(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;Landroid/util/Pair;)V

    .line 41
    iget-object v0, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->this$0:Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

    invoke-static {v0}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->access$100(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->this$0:Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

    .line 42
    invoke-static {v2}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->access$200(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;)Lde/telekom/epub/search/SearchResult;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/search/SearchResult;->size()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->this$0:Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

    iget-object v4, p0, Lde/telekom/epub/search/readium/ControllerSearchResultReadium$1;->val$searchResult:Landroid/util/Pair;

    .line 43
    invoke-virtual {v3, v4}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->getPageForSearchResult(Landroid/util/Pair;)I

    move-result v3

    .line 41
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;->access$300(Lde/telekom/epub/search/readium/ControllerSearchResultReadium;III)V

    return-void
.end method
