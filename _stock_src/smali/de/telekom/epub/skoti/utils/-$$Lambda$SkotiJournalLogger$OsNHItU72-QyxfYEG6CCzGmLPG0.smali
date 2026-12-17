.class public final synthetic Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;

    invoke-direct {v0}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;

    invoke-static {p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->lambda$syncJournalData$1(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)Z

    move-result p1

    return p1
.end method
