.class public final synthetic Lj$/util/stream/-$$Lambda$ForEachOps$ForEachOrderedTask$XLqga2XPr4V7tlS8H12fiz-In-o;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$ForEachOps$ForEachOrderedTask$XLqga2XPr4V7tlS8H12fiz-In-o;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$ForEachOps$ForEachOrderedTask$XLqga2XPr4V7tlS8H12fiz-In-o;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$ForEachOps$ForEachOrderedTask$XLqga2XPr4V7tlS8H12fiz-In-o;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$ForEachOps$ForEachOrderedTask$XLqga2XPr4V7tlS8H12fiz-In-o;->INSTANCE:Lj$/util/stream/-$$Lambda$ForEachOps$ForEachOrderedTask$XLqga2XPr4V7tlS8H12fiz-In-o;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, Lj$/util/stream/ForEachOps$ForEachOrderedTask;->lambda$doCompute$0(I)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
