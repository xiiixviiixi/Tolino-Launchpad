.class public final Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;
.super Ljava/lang/Object;
.source "InvModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/inventory/InvModels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InventoryData"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nInvModels.kt\nKotlin\n*S Kotlin\n*F\n+ 1 InvModels.kt\nde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,409:1\n1849#2,2:410\n1849#2,2:412\n*S KotlinDebug\n*F\n+ 1 InvModels.kt\nde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData\n*L\n33#1:410,2\n44#1:412,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0008H\u00c6\u0003J-\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u001e0\u0005J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001J\t\u0010!\u001a\u00020\"H\u00d6\u0001R \u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015\u00a8\u0006#"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;",
        "",
        "page",
        "Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;",
        "deletedContent",
        "",
        "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
        "lastModifiedDate",
        "",
        "(Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;Ljava/util/List;J)V",
        "getDeletedContent",
        "()Ljava/util/List;",
        "setDeletedContent",
        "(Ljava/util/List;)V",
        "getLastModifiedDate",
        "()J",
        "setLastModifiedDate",
        "(J)V",
        "getPage",
        "()Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;",
        "setPage",
        "(Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;)V",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "getContentValuesFromInventory",
        "Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;",
        "hashCode",
        "",
        "toString",
        "",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private deletedContent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;"
        }
    .end annotation
.end field

.field private lastModifiedDate:J

.field private page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;Ljava/util/List;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;J)V"
        }
    .end annotation

    const-string v0, "page"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deletedContent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    .line 27
    iput-object p2, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    .line 28
    iput-wide p3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;Ljava/util/List;JILjava/lang/Object;)Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget-wide p3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->copy(Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;Ljava/util/List;J)Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    return-object v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    return-wide v0
.end method

.method public final copy(Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;Ljava/util/List;J)Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;J)",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;"
        }
    .end annotation

    const-string v0, "page"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deletedContent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;

    invoke-direct {v0, p1, p2, p3, p4}, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;-><init>(Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;Ljava/util/List;J)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    iget-object v3, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    iget-object v3, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    iget-wide v5, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getContentValuesFromInventory()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 33
    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->getContent()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 410
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem;

    .line 35
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem;->getContentType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/business/parser/JsonParser;->getPublicationType(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 36
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem;->getContentValuesFromDeliverable()Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;

    move-result-object v3

    .line 37
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem;->getResellerId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    :goto_1
    invoke-virtual {v3, v4}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->setResellerId(I)V

    .line 38
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 42
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_6

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 44
    iget-object v3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .line 412
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;

    .line 45
    new-instance v5, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;

    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getDeliverableId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getTransactionId()Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    if-nez v7, :cond_3

    move-object v7, v8

    :cond_3
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->getUuid()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    move-object v8, v4

    :goto_3
    invoke-direct {v5, v6, v7, v8}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 47
    :cond_5
    new-instance v3, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;

    invoke-direct {v3}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;-><init>()V

    .line 48
    invoke-virtual {v3, v2}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->setDeleteEntries(Z)V

    .line 49
    invoke-virtual {v3, v1}, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->setDeletionItems(Ljava/util/ArrayList;)V

    .line 50
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    :cond_6
    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->setInventoryTimestamp(Ljava/lang/String;)V

    return-object v0
.end method

.method public final getDeletedContent()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    return-object v0
.end method

.method public final getLastModifiedDate()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    return-wide v0
.end method

.method public final getPage()Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;
    .locals 1

    .line 26
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    invoke-static {v1, v2}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final setDeletedContent(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    return-void
.end method

.method public final setLastModifiedDate(J)V
    .locals 0

    .line 28
    iput-wide p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    return-void
.end method

.method public final setPage(Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InventoryData(page="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->page:Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", deletedContent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->deletedContent:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastModifiedDate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;->lastModifiedDate:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
