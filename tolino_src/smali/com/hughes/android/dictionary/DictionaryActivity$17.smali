.class Lcom/hughes/android/dictionary/DictionaryActivity$17;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->searchFinished(Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

.field final synthetic val$searchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

.field final synthetic val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index$IndexEntry;Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V
    .locals 0

    .line 1252
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iput-object p3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->val$searchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1256
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-static {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$800(Lcom/hughes/android/dictionary/DictionaryActivity;)Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    move-result-object v0

    if-nez v0, :cond_3

    .line 1257
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    if-eqz v0, :cond_1

    .line 1258
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->isFiltered()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1259
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->clearFiltered()V

    .line 1261
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->val$searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iget v1, v1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    invoke-static {v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$900(Lcom/hughes/android/dictionary/DictionaryActivity;I)V

    goto :goto_0

    .line 1262
    :cond_1
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->val$searchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->multiWordSearchResult:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 1264
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$17;->val$searchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    invoke-virtual {v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setFiltered(Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V

    goto :goto_0

    .line 1266
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This should never happen."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    const-string v0, "QuickDic"

    const-string v1, "More coming, waiting for currentSearchOperation."

    .line 1269
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
