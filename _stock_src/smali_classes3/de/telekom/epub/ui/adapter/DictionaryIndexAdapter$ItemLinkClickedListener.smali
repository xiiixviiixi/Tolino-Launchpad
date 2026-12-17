.class public interface abstract Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;
.super Ljava/lang/Object;
.source "DictionaryIndexAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ItemLinkClickedListener"
.end annotation


# virtual methods
.method public abstract onItemLinkClicked(Ljava/util/List;Ljava/lang/String;)V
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
.end method

.method public abstract onReturnedFromLink(Ljava/lang/String;)V
.end method
