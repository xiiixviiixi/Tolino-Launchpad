.class public final Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;
.super Ljava/lang/Object;
.source "SyncDataModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Patch"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0012\u001a\u00020\u0013J\u0006\u0010\u0014\u001a\u00020\u0013J\u0006\u0010\u0015\u001a\u00020\u0013J\u0006\u0010\u0016\u001a\u00020\u0013R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001c\u0010\t\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R\u001c\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u0017"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
        "",
        "()V",
        "op",
        "",
        "getOp",
        "()Ljava/lang/String;",
        "setOp",
        "(Ljava/lang/String;)V",
        "path",
        "getPath",
        "setPath",
        "value",
        "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;",
        "getValue",
        "()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;",
        "setValue",
        "(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;)V",
        "isBookmark",
        "",
        "isComments",
        "isDogears",
        "isTags",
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
.field private op:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private value:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getOp()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->op:Ljava/lang/String;

    return-object v0
.end method

.method public final getPath()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final getValue()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;
    .locals 1

    .line 18
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->value:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    return-object v0
.end method

.method public final isBookmark()Z
    .locals 6

    .line 24
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->path:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "bookmark"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v3, v2, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_0

    :goto_0
    return v1
.end method

.method public final isComments()Z
    .locals 6

    .line 21
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->path:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "comments"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v3, v2, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_0

    :goto_0
    return v1
.end method

.method public final isDogears()Z
    .locals 6

    .line 27
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->path:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "dogears"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v3, v2, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_0

    :goto_0
    return v1
.end method

.method public final isTags()Z
    .locals 6

    .line 30
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->path:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    check-cast v0, Ljava/lang/CharSequence;

    const-string/jumbo v3, "tags"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v3, v2, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_0

    :goto_0
    return v1
.end method

.method public final setOp(Ljava/lang/String;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->op:Ljava/lang/String;

    return-void
.end method

.method public final setPath(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->path:Ljava/lang/String;

    return-void
.end method

.method public final setValue(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->value:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    return-void
.end method
