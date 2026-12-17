.class public final synthetic L$r8$wrapper$java$util$function$DoubleToLongFunction$-V-WRP;
.super Ljava/lang/Object;
.source "DoubleToLongFunction.java"

# interfaces
.implements Lj$/util/function/DoubleToLongFunction;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/DoubleToLongFunction;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/DoubleToLongFunction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$DoubleToLongFunction$-V-WRP;->wrappedValue:Ljava/util/function/DoubleToLongFunction;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/DoubleToLongFunction;)Lj$/util/function/DoubleToLongFunction;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$DoubleToLongFunction$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$DoubleToLongFunction$-V-WRP;-><init>(Ljava/util/function/DoubleToLongFunction;)V

    return-object v0
.end method


# virtual methods
.method public synthetic applyAsLong(D)J
    .locals 1

    iget-object v0, p0, L$r8$wrapper$java$util$function$DoubleToLongFunction$-V-WRP;->wrappedValue:Ljava/util/function/DoubleToLongFunction;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleToLongFunction;->applyAsLong(D)J

    move-result-wide p1

    return-wide p1
.end method
