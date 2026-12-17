.class public final synthetic L$r8$wrapper$java$util$function$LongToDoubleFunction$-V-WRP;
.super Ljava/lang/Object;
.source "LongToDoubleFunction.java"

# interfaces
.implements Lj$/util/function/LongToDoubleFunction;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/LongToDoubleFunction;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/LongToDoubleFunction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$LongToDoubleFunction$-V-WRP;->wrappedValue:Ljava/util/function/LongToDoubleFunction;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/LongToDoubleFunction;)Lj$/util/function/LongToDoubleFunction;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$LongToDoubleFunction$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$LongToDoubleFunction$-V-WRP;-><init>(Ljava/util/function/LongToDoubleFunction;)V

    return-object v0
.end method


# virtual methods
.method public synthetic applyAsDouble(J)D
    .locals 1

    iget-object v0, p0, L$r8$wrapper$java$util$function$LongToDoubleFunction$-V-WRP;->wrappedValue:Ljava/util/function/LongToDoubleFunction;

    invoke-interface {v0, p1, p2}, Ljava/util/function/LongToDoubleFunction;->applyAsDouble(J)D

    move-result-wide p1

    return-wide p1
.end method
