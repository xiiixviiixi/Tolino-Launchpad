.class public final synthetic Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$LJXptLFpmmIfu8pXru69bz6TGRI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$LJXptLFpmmIfu8pXru69bz6TGRI;->f$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$LJXptLFpmmIfu8pXru69bz6TGRI;->f$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    check-cast p1, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;

    invoke-virtual {v0, p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->lambda$syncJournalData$2$SkotiJournalLogger(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
