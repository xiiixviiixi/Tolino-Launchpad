.class Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;
.super Ljava/lang/Object;
.source "TolinoDictionaryInterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->searchFinished(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

.field final synthetic val$searchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

.field final synthetic val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;Lcom/hughes/android/dictionary/engine/Index$IndexEntry;Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V
    .locals 0

    .line 329
    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    iput-object p2, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iput-object p3, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->val$searchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 333
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-static {v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->access$100(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    move-result-object v0

    if-nez v0, :cond_3

    .line 334
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    if-eqz v0, :cond_1

    .line 335
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->isFiltered()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 336
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->clearFiltered()V

    .line 338
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-static {v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->access$200(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 339
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-static {v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->access$200(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;

    move-result-object v0

    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iget v1, v1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    invoke-interface {v0, v1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;->onSearchFinished(I)V

    goto :goto_0

    .line 342
    :cond_1
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->val$searchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    iget-object v0, v0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->multiWordSearchResult:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 344
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$2;->val$searchOperation:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    invoke-virtual {v0, v1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->setFiltered(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V

    goto :goto_0

    .line 346
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This should never happen."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    const-string v0, "QuickDic"

    const-string v1, "More coming, waiting for currentSearchOperation."

    .line 349
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method
