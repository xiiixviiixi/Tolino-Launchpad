.class Lcom/hughes/android/dictionary/DictionaryActivity$3;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V
    .locals 0

    .line 770
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "QuickDic"

    .line 774
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 776
    :try_start_0
    new-instance v3, Lcom/hughes/android/dictionary/DictionaryActivity$3$1;

    invoke-direct {v3, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$3$1;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity$3;)V

    invoke-static {v3}, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->init(Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;)Z

    .line 790
    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v3, v3, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v3, v3, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hughes/android/dictionary/engine/Index;

    .line 791
    iget-object v5, v4, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    const/4 v6, 0x0

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iget-object v5, v5, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    .line 792
    invoke-virtual {v4, v5}, Lcom/hughes/android/dictionary/engine/Index;->findExact(Ljava/lang/String;)Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object v4

    .line 793
    iget-object v6, v4, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 794
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Couldn\'t find token: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v4, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 797
    :cond_1
    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$502(Lcom/hughes/android/dictionary/DictionaryActivity;Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v3, "Exception while prepping.  This can happen if dictionary is closed while search is happening."

    .line 799
    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 802
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Prepping indices took:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
