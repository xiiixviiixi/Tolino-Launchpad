.class public final synthetic Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$FSdEtTsChJZl6ClSQ3E9IdrW_MY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$FSdEtTsChJZl6ClSQ3E9IdrW_MY;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$FSdEtTsChJZl6ClSQ3E9IdrW_MY;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->lambda$runPendingSync$6$SkotiPresenter(Ljava/lang/Boolean;)V

    return-void
.end method
