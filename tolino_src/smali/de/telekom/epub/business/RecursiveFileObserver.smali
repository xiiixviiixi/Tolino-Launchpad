.class public final Lde/telekom/epub/business/RecursiveFileObserver;
.super Ljava/lang/Object;
.source "RecursiveFileObserver.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0018\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0002\u0010\u0008J\u000e\u0010\u000c\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u0006J\u000e\u0010\u000e\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u0006J\u0018\u0010\u000f\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u0006H\u0002J(\u0010\u0011\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u00132\u0006\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u0013H\u0002J\u0006\u0010\u0015\u001a\u00020\u0007J\u0006\u0010\u0016\u001a\u00020\u0007R \u0010\u0004\u001a\u0014\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lde/telekom/epub/business/RecursiveFileObserver;",
        "",
        "orgMask",
        "",
        "callback",
        "Lkotlin/Function2;",
        "Ljava/io/File;",
        "",
        "(ILkotlin/jvm/functions/Function2;)V",
        "mask",
        "observer",
        "Lde/telekom/epub/business/INotifyFileObserver;",
        "addDirectory",
        "path",
        "addDirectoryNonRecursive",
        "callCallback",
        "event",
        "onEvent",
        "wd",
        "",
        "name",
        "startWatching",
        "stopWatching",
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
.field private final callback:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Integer;",
            "Ljava/io/File;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final mask:I

.field private observer:Lde/telekom/epub/business/INotifyFileObserver;

.field private final orgMask:I


# direct methods
.method public constructor <init>(ILkotlin/jvm/functions/Function2;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/io/File;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lde/telekom/epub/business/RecursiveFileObserver;->orgMask:I

    .line 13
    iput-object p2, p0, Lde/telekom/epub/business/RecursiveFileObserver;->callback:Lkotlin/jvm/functions/Function2;

    or-int/lit16 p1, p1, 0x100

    or-int/lit16 p1, p1, 0x800

    or-int/lit16 p1, p1, 0x80

    or-int/lit8 p1, p1, 0x40

    .line 16
    iput p1, p0, Lde/telekom/epub/business/RecursiveFileObserver;->mask:I

    .line 17
    new-instance p1, Lde/telekom/epub/business/INotifyFileObserver;

    new-instance p2, Lde/telekom/epub/business/RecursiveFileObserver$observer$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/business/RecursiveFileObserver$observer$1;-><init>(Lde/telekom/epub/business/RecursiveFileObserver;)V

    check-cast p2, Lkotlin/jvm/functions/Function4;

    invoke-direct {p1, p2}, Lde/telekom/epub/business/INotifyFileObserver;-><init>(Lkotlin/jvm/functions/Function4;)V

    iput-object p1, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    return-void
.end method

.method public static final synthetic access$onEvent(Lde/telekom/epub/business/RecursiveFileObserver;ILjava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2, p3, p4}, Lde/telekom/epub/business/RecursiveFileObserver;->onEvent(ILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method private final callCallback(ILjava/io/File;)V
    .locals 2

    .line 28
    iget v0, p0, Lde/telekom/epub/business/RecursiveFileObserver;->orgMask:I

    and-int/2addr v0, p1

    const v1, 0xffff

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 29
    iget-object v0, p0, Lde/telekom/epub/business/RecursiveFileObserver;->callback:Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private final onEvent(ILjava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 42
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, p4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    and-int/lit16 p2, p3, 0x100

    const-string p4, "fullPath.absolutePath"

    if-eqz p2, :cond_0

    .line 46
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 48
    iget-object p2, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, p0, Lde/telekom/epub/business/RecursiveFileObserver;->mask:I

    invoke-virtual {p2, v1, v2}, Lde/telekom/epub/business/INotifyFileObserver;->addWatch(Ljava/lang/String;I)I

    :cond_0
    and-int/lit16 p2, p3, 0x800

    if-eqz p2, :cond_1

    .line 54
    iget-object p2, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    invoke-virtual {p2, p1}, Lde/telekom/epub/business/INotifyFileObserver;->rmWatch(I)V

    :cond_1
    and-int/lit16 p1, p3, 0x80

    if-eqz p1, :cond_2

    const/high16 p1, 0x40000000    # 2.0f

    and-int/2addr p1, p3

    if-eqz p1, :cond_2

    .line 58
    iget-object p1, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget p4, p0, Lde/telekom/epub/business/RecursiveFileObserver;->mask:I

    invoke-virtual {p1, p2, p4}, Lde/telekom/epub/business/INotifyFileObserver;->addWatch(Ljava/lang/String;I)I

    .line 62
    :cond_2
    invoke-direct {p0, p3, v0}, Lde/telekom/epub/business/RecursiveFileObserver;->callCallback(ILjava/io/File;)V

    return-void
.end method


# virtual methods
.method public final addDirectory(Ljava/io/File;)V
    .locals 6

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    .line 73
    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    :cond_0
    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 76
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 77
    iget-object v1, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "file.absolutePath"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, p0, Lde/telekom/epub/business/RecursiveFileObserver;->mask:I

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/INotifyFileObserver;->addWatch(Ljava/lang/String;I)I

    .line 79
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const-string/jumbo v1, "subFiles"

    .line 80
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    array-length v2, p1

    :cond_1
    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    .line 81
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "."

    const-string v5, ".."

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 82
    invoke-virtual {v3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final addDirectoryNonRecursive(Ljava/io/File;)V
    .locals 2

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v1, "path.absolutePath"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, p0, Lde/telekom/epub/business/RecursiveFileObserver;->mask:I

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/business/INotifyFileObserver;->addWatch(Ljava/lang/String;I)I

    return-void
.end method

.method public final startWatching()V
    .locals 1

    .line 101
    iget-object v0, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    invoke-virtual {v0}, Lde/telekom/epub/business/INotifyFileObserver;->startWatching()V

    return-void
.end method

.method public final stopWatching()V
    .locals 1

    .line 108
    iget-object v0, p0, Lde/telekom/epub/business/RecursiveFileObserver;->observer:Lde/telekom/epub/business/INotifyFileObserver;

    invoke-virtual {v0}, Lde/telekom/epub/business/INotifyFileObserver;->stopWatching()V

    return-void
.end method
