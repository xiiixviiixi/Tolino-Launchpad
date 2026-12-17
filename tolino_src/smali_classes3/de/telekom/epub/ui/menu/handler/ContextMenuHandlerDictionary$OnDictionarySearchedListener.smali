.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnDictionarySearchedListener"
.end annotation


# instance fields
.field private final isTranslationLookup:Z

.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V
    .locals 0

    .line 307
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 308
    iput-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->isTranslationLookup:Z

    return-void
.end method

.method private applySearchResultOnWebviewWhenAvailable(I)Z
    .locals 6

    .line 320
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    const/4 v1, 0x1

    iput v1, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 322
    instance-of v2, v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    if-eqz v2, :cond_3

    .line 323
    check-cast v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/engine/TokenRow;->getIndexEntry()Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object v0

    .line 324
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 325
    sget-boolean v3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v3, :cond_0

    .line 326
    invoke-static {}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "queryString: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    :cond_0
    iget-object v3, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 330
    iget-object v3, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 331
    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->checkExactMatchOnNextItem(ILjava/lang/String;)Z

    move-result p1

    xor-int/2addr p1, v1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    if-eqz p1, :cond_2

    .line 334
    iget-object p1, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    .line 335
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 336
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    .line 337
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    .line 338
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v2, "text/html"

    const-string v3, "UTF-8"

    invoke-virtual {v0, p1, v2, v3}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return v1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method private checkExactMatchOnNextItem(ILjava/lang/String;)Z
    .locals 5

    add-int/lit8 v0, p1, 0x64

    .line 359
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_0
    const/4 v1, 0x1

    add-int/2addr p1, v1

    .line 363
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    move-result-object v2

    invoke-virtual {v2, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object v2

    const/4 v3, 0x0

    if-lt p1, v0, :cond_1

    return v3

    .line 367
    :cond_1
    instance-of v4, v2, Lcom/hughes/android/dictionary/engine/TokenRow;

    if-eqz v4, :cond_0

    .line 369
    check-cast v2, Lcom/hughes/android/dictionary/engine/TokenRow;

    invoke-virtual {v2}, Lcom/hughes/android/dictionary/engine/TokenRow;->getIndexEntry()Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object p1

    .line 370
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_2

    .line 371
    invoke-static {}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "next searchResult: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    :cond_2
    iget-object v0, p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 375
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    .line 376
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    .line 378
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    .line 379
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v1, "text/html"

    const-string v2, "UTF-8"

    invoke-virtual {v0, p1, v1, v2}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    move v3, p2

    :cond_4
    return v3
.end method


# virtual methods
.method public onSearchFinished(I)V
    .locals 3

    .line 390
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 391
    invoke-static {}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "jumpToRow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    .line 394
    iget-boolean v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->isTranslationLookup:Z

    if-nez v1, :cond_1

    .line 395
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->applySearchResultOnWebviewWhenAvailable(I)Z

    move-result v0

    :cond_1
    if-nez v0, :cond_2

    .line 398
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/views/DictionaryPagingView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setRow(I)V

    :cond_2
    return-void
.end method
