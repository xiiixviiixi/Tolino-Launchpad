.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$kyDEbqMz19azVEd-x3W3Ah-9NUo;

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

    check-cast p1, Lretrofit2/Response;

    invoke-static {p1}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
