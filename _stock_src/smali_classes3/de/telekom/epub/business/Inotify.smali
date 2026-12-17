.class public final Lde/telekom/epub/business/Inotify;
.super Ljava/lang/Object;
.source "Inotify.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0004J\u0008\u0010\t\u001a\u00020\nH\u0004J\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cJ\u000e\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lde/telekom/epub/business/Inotify;",
        "",
        "()V",
        "fd",
        "",
        "addWatch",
        "path",
        "",
        "mask",
        "finalize",
        "",
        "poll",
        "",
        "Lde/telekom/epub/business/Event;",
        "rmWatch",
        "wd",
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
.field private final fd:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    sget-object v0, Lde/telekom/epub/business/InotifyAPI;->Companion:Lde/telekom/epub/business/InotifyAPI$Companion;

    invoke-virtual {v0}, Lde/telekom/epub/business/InotifyAPI$Companion;->getINSTANCE()Lde/telekom/epub/business/InotifyAPI;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/business/InotifyAPI;->inotify_init()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/business/Inotify;->fd:I

    if-ltz v0, :cond_0

    return-void

    .line 80
    :cond_0
    new-instance v0, Lcom/sun/jna/LastErrorException;

    invoke-static {}, Lcom/sun/jna/Native;->getLastError()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/sun/jna/LastErrorException;-><init>(I)V

    throw v0
.end method


# virtual methods
.method public final addWatch(Ljava/lang/String;I)I
    .locals 2

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    sget-object v0, Lde/telekom/epub/business/InotifyAPI;->Companion:Lde/telekom/epub/business/InotifyAPI$Companion;

    invoke-virtual {v0}, Lde/telekom/epub/business/InotifyAPI$Companion;->getINSTANCE()Lde/telekom/epub/business/InotifyAPI;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/business/Inotify;->fd:I

    invoke-interface {v0, v1, p1, p2}, Lde/telekom/epub/business/InotifyAPI;->inotify_add_watch(ILjava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_0

    return p1

    .line 96
    :cond_0
    new-instance p1, Lcom/sun/jna/LastErrorException;

    invoke-static {}, Lcom/sun/jna/Native;->getLastError()I

    move-result p2

    invoke-direct {p1, p2}, Lcom/sun/jna/LastErrorException;-><init>(I)V

    throw p1
.end method

.method protected final finalize()V
    .locals 2

    .line 158
    sget-object v0, Lde/telekom/epub/business/InotifyAPI;->Companion:Lde/telekom/epub/business/InotifyAPI$Companion;

    invoke-virtual {v0}, Lde/telekom/epub/business/InotifyAPI$Companion;->getINSTANCE()Lde/telekom/epub/business/InotifyAPI;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/business/Inotify;->fd:I

    invoke-interface {v0, v1}, Lde/telekom/epub/business/InotifyAPI;->close(I)I

    return-void
.end method

.method public final poll()Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/Event;",
            ">;"
        }
    .end annotation

    .line 118
    new-instance v0, Lcom/sun/jna/Memory;

    const/16 v1, 0x2200

    int-to-long v2, v1

    invoke-direct {v0, v2, v3}, Lcom/sun/jna/Memory;-><init>(J)V

    .line 120
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 122
    sget-object v3, Lde/telekom/epub/business/InotifyAPI;->Companion:Lde/telekom/epub/business/InotifyAPI$Companion;

    invoke-virtual {v3}, Lde/telekom/epub/business/InotifyAPI$Companion;->getINSTANCE()Lde/telekom/epub/business/InotifyAPI;

    move-result-object v3

    iget v4, p0, Lde/telekom/epub/business/Inotify;->fd:I

    move-object v5, v0

    check-cast v5, Lcom/sun/jna/Pointer;

    invoke-interface {v3, v4, v5, v1}, Lde/telekom/epub/business/InotifyAPI;->read(ILcom/sun/jna/Pointer;I)I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_4

    if-nez v1, :cond_0

    .line 129
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const-wide/16 v3, 0x0

    move-wide v5, v3

    :goto_0
    int-to-long v7, v1

    cmp-long v9, v5, v7

    if-gez v9, :cond_3

    sub-long/2addr v7, v5

    const-wide/16 v9, 0x10

    cmp-long v11, v7, v9

    if-gtz v11, :cond_1

    goto :goto_1

    :cond_1
    add-long v7, v5, v3

    .line 138
    invoke-virtual {v0, v7, v8}, Lcom/sun/jna/Memory;->getInt(J)I

    move-result v7

    const/4 v8, 0x4

    int-to-long v8, v8

    add-long/2addr v8, v5

    .line 139
    invoke-virtual {v0, v8, v9}, Lcom/sun/jna/Memory;->getInt(J)I

    move-result v8

    const/16 v9, 0xc

    int-to-long v9, v9

    add-long/2addr v9, v5

    .line 141
    invoke-virtual {v0, v9, v10}, Lcom/sun/jna/Memory;->getInt(J)I

    move-result v9

    const/16 v10, 0x10

    int-to-long v11, v10

    add-long/2addr v11, v5

    .line 142
    invoke-virtual {v0, v11, v12}, Lcom/sun/jna/Memory;->getString(J)Ljava/lang/String;

    move-result-object v11

    add-int/2addr v9, v10

    int-to-long v9, v9

    add-long/2addr v5, v9

    and-int/lit16 v9, v8, 0x4000

    if-eqz v9, :cond_2

    goto :goto_0

    .line 151
    :cond_2
    new-instance v9, Lde/telekom/epub/business/Event;

    const-string v10, "name"

    invoke-static {v11, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v9, v7, v8, v11}, Lde/telekom/epub/business/Event;-><init>(IILjava/lang/String;)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    :goto_1
    return-object v2

    .line 124
    :cond_4
    new-instance v0, Lcom/sun/jna/LastErrorException;

    invoke-static {}, Lcom/sun/jna/Native;->getLastError()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/sun/jna/LastErrorException;-><init>(I)V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public final rmWatch(I)V
    .locals 2

    .line 108
    sget-object v0, Lde/telekom/epub/business/InotifyAPI;->Companion:Lde/telekom/epub/business/InotifyAPI$Companion;

    invoke-virtual {v0}, Lde/telekom/epub/business/InotifyAPI$Companion;->getINSTANCE()Lde/telekom/epub/business/InotifyAPI;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/business/Inotify;->fd:I

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/business/InotifyAPI;->inotify_rm_watch(II)I

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 109
    :cond_0
    new-instance p1, Lcom/sun/jna/LastErrorException;

    invoke-static {}, Lcom/sun/jna/Native;->getLastError()I

    move-result v0

    invoke-direct {p1, v0}, Lcom/sun/jna/LastErrorException;-><init>(I)V

    throw p1
.end method
