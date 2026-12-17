.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WikiLinkClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 416
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;)V
    .locals 0

    .line 416
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    return-void
.end method


# virtual methods
.method public onItemLinkClicked(Ljava/util/List;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 422
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$802(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z

    .line 424
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    .line 426
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object p2

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v1}, Landroid/webkit/WebView;->scrollTo(II)V

    .line 427
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iput v0, p2, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    .line 428
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->resetNumberOfWebviewColumns()V

    .line 429
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    .line 430
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->clearHistory()V

    .line 431
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 432
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->clearDisappearingChildren()V

    .line 433
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object p2

    const-string v1, "about:blank"

    invoke-virtual {p2, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 435
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    .line 436
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object p2

    const-string v0, "text/html"

    const-string v1, "UTF-8"

    invoke-virtual {p2, p1, v0, v1}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public onReturnedFromLink(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
