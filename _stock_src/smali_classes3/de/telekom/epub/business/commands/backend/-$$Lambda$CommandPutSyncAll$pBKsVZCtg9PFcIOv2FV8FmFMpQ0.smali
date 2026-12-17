.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$pBKsVZCtg9PFcIOv2FV8FmFMpQ0;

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

    check-cast p1, Lretrofit2/Response;

    invoke-static {p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->lambda$performSyncOperations$5(Lretrofit2/Response;)V

    return-void
.end method
