.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;-><init>()V

    sput-object v0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;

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

    check-cast p1, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;

    invoke-static {p1}, Lde/telekom/epub/business/rxnet/RxManager;->lambda$authFlow$8(Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
