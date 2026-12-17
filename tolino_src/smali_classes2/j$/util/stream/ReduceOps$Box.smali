.class abstract Lj$/util/stream/ReduceOps$Box;
.super Ljava/lang/Object;
.source ""


# instance fields
.field state:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 667
    .local p0, "this":Lj$/util/stream/ReduceOps$Box;, "Ljava/util/stream/ReduceOps$Box<TU;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 1

    .line 670
    .local p0, "this":Lj$/util/stream/ReduceOps$Box;, "Ljava/util/stream/ReduceOps$Box<TU;>;"
    iget-object v0, p0, Lj$/util/stream/ReduceOps$Box;->state:Ljava/lang/Object;

    return-object v0
.end method
