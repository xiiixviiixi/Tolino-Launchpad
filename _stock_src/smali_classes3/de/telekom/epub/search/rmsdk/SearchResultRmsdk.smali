.class public Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;
.super Lde/telekom/epub/search/SearchResult;
.source "SearchResultRmsdk.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/search/SearchResult<",
        "Lde/telekom/epub/dom/interfaces/Location;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/search/SearchResult;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 26
    new-instance v0, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk$1Cleaner;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk$1Cleaner;-><init>(Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;)V

    .line 27
    invoke-virtual {p0, v0}, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;->acceptAll(Lde/telekom/epub/search/SearchResult$Visitor;)V

    .line 30
    invoke-super {p0}, Lde/telekom/epub/search/SearchResult;->close()V

    return-void
.end method
