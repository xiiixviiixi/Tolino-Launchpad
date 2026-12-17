.class public final synthetic Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;

    invoke-direct {v0}, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;-><init>()V

    sput-object v0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;->INSTANCE:Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;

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

    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-static {p1}, Lde/telekom/epub/reader/OpenReaderHandler;->lambda$downloadDeliverable$1(Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method
