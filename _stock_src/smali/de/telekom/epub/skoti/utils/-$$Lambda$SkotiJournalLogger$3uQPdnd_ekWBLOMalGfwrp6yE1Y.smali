.class public final synthetic Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$3uQPdnd_ekWBLOMalGfwrp6yE1Y;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$3uQPdnd_ekWBLOMalGfwrp6yE1Y;->f$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$3uQPdnd_ekWBLOMalGfwrp6yE1Y;->f$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->lambda$storeNewJournalData$5$SkotiJournalLogger(Ljava/util/List;)V

    return-void
.end method
