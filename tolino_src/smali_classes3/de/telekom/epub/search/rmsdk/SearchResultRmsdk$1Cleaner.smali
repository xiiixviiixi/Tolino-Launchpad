.class Lde/telekom/epub/search/rmsdk/SearchResultRmsdk$1Cleaner;
.super Ljava/lang/Object;
.source "SearchResultRmsdk.java"

# interfaces
.implements Lde/telekom/epub/search/SearchResult$Visitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;->close()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Cleaner"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/search/SearchResult$Visitor<",
        "Lde/telekom/epub/dom/interfaces/Location;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;


# direct methods
.method constructor <init>(Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lde/telekom/epub/search/rmsdk/SearchResultRmsdk$1Cleaner;->this$0:Lde/telekom/epub/search/rmsdk/SearchResultRmsdk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public visit(Landroid/util/Pair;)V
    .locals 1

    .line 21
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/dom/interfaces/Location;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    .line 22
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lde/telekom/epub/dom/interfaces/Location;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    return-void
.end method
