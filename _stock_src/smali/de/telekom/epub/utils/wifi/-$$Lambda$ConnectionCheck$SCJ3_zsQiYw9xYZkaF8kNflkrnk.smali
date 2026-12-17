.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$SCJ3_zsQiYw9xYZkaF8kNflkrnk()Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    move-result-object v0

    return-object v0
.end method
