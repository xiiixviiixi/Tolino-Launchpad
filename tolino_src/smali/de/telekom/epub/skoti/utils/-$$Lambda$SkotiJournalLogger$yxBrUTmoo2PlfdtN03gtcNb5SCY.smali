.class public final synthetic Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$yxBrUTmoo2PlfdtN03gtcNb5SCY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$yxBrUTmoo2PlfdtN03gtcNb5SCY;->f$0:Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$yxBrUTmoo2PlfdtN03gtcNb5SCY;->f$0:Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->lambda$backendReadingTimeFlow$7(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
