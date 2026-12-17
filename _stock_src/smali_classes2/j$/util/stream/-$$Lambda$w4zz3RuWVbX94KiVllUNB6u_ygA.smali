.class public final synthetic Lj$/util/stream/-$$Lambda$w4zz3RuWVbX94KiVllUNB6u_ygA;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/LongFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$w4zz3RuWVbX94KiVllUNB6u_ygA;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$w4zz3RuWVbX94KiVllUNB6u_ygA;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$w4zz3RuWVbX94KiVllUNB6u_ygA;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$w4zz3RuWVbX94KiVllUNB6u_ygA;->INSTANCE:Lj$/util/stream/-$$Lambda$w4zz3RuWVbX94KiVllUNB6u_ygA;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(J)Ljava/lang/Object;
    .locals 0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
