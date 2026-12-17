.class public final synthetic Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/Supplier;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;->INSTANCE:Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    new-instance v0, Lj$/util/stream/FindOps$FindSink$OfInt;

    invoke-direct {v0}, Lj$/util/stream/FindOps$FindSink$OfInt;-><init>()V

    return-object v0
.end method
