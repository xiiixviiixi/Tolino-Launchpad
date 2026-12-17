.class public final synthetic Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;

    invoke-direct {v0}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;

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

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lde/telekom/epub/skoti/utils/SkotiInventory;->lambda$parseAndAddSkotiChapter$0(Ljava/util/List;)V

    return-void
.end method
