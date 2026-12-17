.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$t9hIsTn_uzAnpI-uMbGC9UtVWJ4;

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

    check-cast p1, Lretrofit2/Response;

    invoke-static {p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->lambda$performSyncOperations$6(Lretrofit2/Response;)Z

    move-result p1

    return p1
.end method
