.class public final synthetic Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$-MIs-4UQrc0U2f1LbtPdXjUrzFE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/library/SkotiPresenter$1;

.field public final synthetic f$1:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/library/SkotiPresenter$1;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$-MIs-4UQrc0U2f1LbtPdXjUrzFE;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter$1;

    iput-object p2, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$-MIs-4UQrc0U2f1LbtPdXjUrzFE;->f$1:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$-MIs-4UQrc0U2f1LbtPdXjUrzFE;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter$1;

    iget-object v1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$-MIs-4UQrc0U2f1LbtPdXjUrzFE;->f$1:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->lambda$onCallFailed$0$SkotiPresenter$1(Ljava/lang/Throwable;)V

    return-void
.end method
