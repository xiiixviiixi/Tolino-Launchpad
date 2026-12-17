.class final Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;
.super Lkotlin/jvm/internal/Lambda;
.source "BookFileTracker.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/BookFileTracker;->onDelete(Ljava/io/File;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        ""
    }
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $isDirectory:Z

.field final synthetic $path:Ljava/io/File;


# direct methods
.method constructor <init>(ZLjava/io/File;)V
    .locals 0

    iput-boolean p1, p0, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;->$isDirectory:Z

    iput-object p2, p0, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;->$path:Ljava/io/File;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 293
    invoke-virtual {p0}, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 7

    .line 294
    iget-boolean v0, p0, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;->$isDirectory:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 295
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;->$path:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 299
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    .line 298
    invoke-static {v2, v3, v4, v5, v6}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;

    move-result-object v2

    .line 304
    new-instance v3, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    invoke-direct {v3, v2, v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Ljava/util/List;Z)V

    .line 305
    invoke-virtual {v3}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V

    .line 307
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_1

    .line 311
    :cond_0
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;->$path:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    if-nez v0, :cond_2

    :cond_1
    :goto_1
    return-void

    .line 312
    :cond_2
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 313
    new-instance v2, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Ljava/util/List;Z)V

    .line 314
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V

    goto :goto_0
.end method
