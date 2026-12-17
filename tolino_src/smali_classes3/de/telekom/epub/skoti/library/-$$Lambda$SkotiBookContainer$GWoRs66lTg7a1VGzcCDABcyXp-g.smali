.class public final synthetic Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$GWoRs66lTg7a1VGzcCDABcyXp-g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Supplier;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$GWoRs66lTg7a1VGzcCDABcyXp-g;->f$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$GWoRs66lTg7a1VGzcCDABcyXp-g;->f$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->lambda$updateThreadAction$0$SkotiBookContainer()Lorg/reactivestreams/Publisher;

    move-result-object v0

    return-object v0
.end method
