.class public final synthetic Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;

    invoke-direct {v0}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    invoke-static {p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->lambda$syncJournalData$4(Ljava/lang/Integer;)V

    return-void
.end method
