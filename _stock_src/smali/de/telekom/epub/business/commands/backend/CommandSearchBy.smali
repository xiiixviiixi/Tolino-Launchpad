.class public Lde/telekom/epub/business/commands/backend/CommandSearchBy;
.super Ljava/lang/Object;
.source "CommandSearchBy.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# instance fields
.field private final sarchResultListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

.field private final searchText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->searchText:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->sarchResultListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

    return-void
.end method

.method private searchLocally(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanSearchResult;",
            ">;"
        }
    .end annotation

    .line 74
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 75
    sget-object v1, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->ALL_EXCEPT_SKOTI:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectItemsBySearch(Ljava/lang/String;Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;)Landroid/database/Cursor;

    move-result-object p1

    .line 76
    invoke-static {p1}, Lde/telekom/epub/business/service/HelperCursorToBean;->searchResultsFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0

    .line 77
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 2

    .line 54
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->searchText:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 57
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->searchText:Ljava/lang/String;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->searchLocally(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_1

    .line 55
    :cond_1
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 59
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->sarchResultListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;->setResults(Ljava/util/List;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 2

    .line 65
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 66
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->searchText:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandSearchBy;->searchText:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method
