.class public final synthetic Lj$/util/stream/-$$Lambda$0HimmAYr5h1pFdNckEhxJ9y9Zqk;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/DoubleFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$0HimmAYr5h1pFdNckEhxJ9y9Zqk;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$0HimmAYr5h1pFdNckEhxJ9y9Zqk;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$0HimmAYr5h1pFdNckEhxJ9y9Zqk;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$0HimmAYr5h1pFdNckEhxJ9y9Zqk;->INSTANCE:Lj$/util/stream/-$$Lambda$0HimmAYr5h1pFdNckEhxJ9y9Zqk;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(D)Ljava/lang/Object;
    .locals 0

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
