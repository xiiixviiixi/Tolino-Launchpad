.class public final synthetic Lj$/util/stream/-$$Lambda$LongPipeline$C2qxkG-7ctBwIL2ufjYSA46AbOM;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/Supplier;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$C2qxkG-7ctBwIL2ufjYSA46AbOM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$LongPipeline$C2qxkG-7ctBwIL2ufjYSA46AbOM;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$LongPipeline$C2qxkG-7ctBwIL2ufjYSA46AbOM;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$LongPipeline$C2qxkG-7ctBwIL2ufjYSA46AbOM;->INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$C2qxkG-7ctBwIL2ufjYSA46AbOM;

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

    invoke-static {}, Lj$/util/stream/LongPipeline;->lambda$average$1()[J

    move-result-object v0

    return-object v0
.end method
