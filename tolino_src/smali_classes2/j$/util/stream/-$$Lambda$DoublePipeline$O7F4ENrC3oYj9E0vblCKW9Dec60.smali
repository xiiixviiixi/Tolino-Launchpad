.class public final synthetic Lj$/util/stream/-$$Lambda$DoublePipeline$O7F4ENrC3oYj9E0vblCKW9Dec60;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/Supplier;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$O7F4ENrC3oYj9E0vblCKW9Dec60;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$DoublePipeline$O7F4ENrC3oYj9E0vblCKW9Dec60;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$DoublePipeline$O7F4ENrC3oYj9E0vblCKW9Dec60;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$DoublePipeline$O7F4ENrC3oYj9E0vblCKW9Dec60;->INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$O7F4ENrC3oYj9E0vblCKW9Dec60;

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

    invoke-static {}, Lj$/util/stream/DoublePipeline;->lambda$average$4()[D

    move-result-object v0

    return-object v0
.end method
