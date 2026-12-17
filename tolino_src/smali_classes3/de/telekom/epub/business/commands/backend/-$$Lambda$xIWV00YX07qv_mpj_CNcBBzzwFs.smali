.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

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

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    return-void
.end method
