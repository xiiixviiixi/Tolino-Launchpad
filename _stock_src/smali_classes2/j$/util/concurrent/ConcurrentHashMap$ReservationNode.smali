.class final Lj$/util/concurrent/ConcurrentHashMap$ReservationNode;
.super Lj$/util/concurrent/ConcurrentHashMap$Node;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lj$/util/concurrent/ConcurrentHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ReservationNode"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 2145
    .local p0, "this":Lj$/util/concurrent/ConcurrentHashMap$ReservationNode;, "Ljava/util/concurrent/ConcurrentHashMap$ReservationNode<TK;TV;>;"
    const/4 v0, -0x3

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1, v1}, Lj$/util/concurrent/ConcurrentHashMap$Node;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/ConcurrentHashMap$Node;)V

    .line 2146
    return-void
.end method


# virtual methods
.method find(ILjava/lang/Object;)Lj$/util/concurrent/ConcurrentHashMap$Node;
    .locals 1
    .param p1, "h"    # I
    .param p2, "k"    # Ljava/lang/Object;

    .line 2149
    .local p0, "this":Lj$/util/concurrent/ConcurrentHashMap$ReservationNode;, "Ljava/util/concurrent/ConcurrentHashMap$ReservationNode<TK;TV;>;"
    const/4 v0, 0x0

    return-object v0
.end method
