.class public final Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;
.super Ljava/lang/Object;
.source "SyncDataModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Revision"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0002\u0010\u0003J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0001H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0001H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u001c\u0010\u0002\u001a\u0004\u0018\u00010\u0001X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005\"\u0004\u0008\u0006\u0010\u0003\u00a8\u0006\u0010"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;",
        "",
        "revision",
        "(Ljava/lang/Object;)V",
        "getRevision",
        "()Ljava/lang/Object;",
        "setRevision",
        "component1",
        "copy",
        "equals",
        "",
        "other",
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
.field private revision:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;Ljava/lang/Object;ILjava/lang/Object;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->copy(Ljava/lang/Object;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    return-object v0
.end method

.method public final copy(Ljava/lang/Object;)Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;

    invoke-direct {v0, p1}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    iget-object p1, p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getRevision()Ljava/lang/Object;
    .locals 1

    .line 89
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    return v0
.end method

.method public final setRevision(Ljava/lang/Object;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Revision(revision="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;->revision:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
