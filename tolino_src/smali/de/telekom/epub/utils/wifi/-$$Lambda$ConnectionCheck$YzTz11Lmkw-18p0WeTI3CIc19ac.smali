.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;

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

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$hasConnectionSilent$8(Ljava/lang/Boolean;)Z

    move-result p1

    return p1
.end method
