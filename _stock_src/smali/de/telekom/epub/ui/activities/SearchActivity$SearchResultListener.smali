.class public interface abstract Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;
.super Ljava/lang/Object;
.source "SearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SearchResultListener"
.end annotation


# virtual methods
.method public abstract onSearchFinished()V
.end method

.method public abstract setResults(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanSearchResult;",
            ">;)V"
        }
    .end annotation
.end method
