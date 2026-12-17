.class public final Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;
.super Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Syncable;
.source "SyncDataModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Dogear"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J!\u0010\u000e\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001J)\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u001bJ\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001R\u001c\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0007\"\u0004\u0008\u000b\u0010\t\u00a8\u0006\u001d"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;",
        "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Syncable;",
        "name",
        "",
        "position",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getName",
        "()Ljava/lang/String;",
        "setName",
        "(Ljava/lang/String;)V",
        "getPosition",
        "setPosition",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "setSyncable",
        "",
        "revision",
        "modified",
        "",
        "transientId",
        "(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;)V",
        "toString",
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
.field private name:Ljava/lang/String;

.field private position:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    .line 63
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Syncable;-><init>(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 61
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->copy(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    iget-object v3, p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    iget-object p1, p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPosition()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public final setName(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    return-void
.end method

.method public final setPosition(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    return-void
.end method

.method public final setSyncable(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->setRevision(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p0, p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->setModified(Ljava/lang/Long;)V

    .line 67
    invoke-virtual {p0, p3}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->setTransientId(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dogear(name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", position="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;->position:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
