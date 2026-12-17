.class public final synthetic Lde/telekom/epub/reader/-$$Lambda$BackendSyncUtil$IwRZQ7tdO40fdf8YECPazFOoq7E;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/reader/BackendSyncUtil;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/reader/BackendSyncUtil;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/-$$Lambda$BackendSyncUtil$IwRZQ7tdO40fdf8YECPazFOoq7E;->f$0:Lde/telekom/epub/reader/BackendSyncUtil;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/reader/-$$Lambda$BackendSyncUtil$IwRZQ7tdO40fdf8YECPazFOoq7E;->f$0:Lde/telekom/epub/reader/BackendSyncUtil;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/BackendSyncUtil;->lambda$fireSyncToThatBackend$0$BackendSyncUtil(Ljava/lang/Boolean;)V

    return-void
.end method
