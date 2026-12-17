.class public final synthetic Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;

    invoke-direct {v0}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->lambda$syncJournalData$0(Ljava/util/List;)Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;

    move-result-object p1

    return-object p1
.end method
