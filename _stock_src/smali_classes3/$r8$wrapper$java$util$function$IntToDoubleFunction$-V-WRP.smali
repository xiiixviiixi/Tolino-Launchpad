.class public final synthetic L$r8$wrapper$java$util$function$IntToDoubleFunction$-V-WRP;
.super Ljava/lang/Object;
.source "IntToDoubleFunction.java"

# interfaces
.implements Lj$/util/function/IntToDoubleFunction;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/IntToDoubleFunction;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/IntToDoubleFunction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$IntToDoubleFunction$-V-WRP;->wrappedValue:Ljava/util/function/IntToDoubleFunction;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/IntToDoubleFunction;)Lj$/util/function/IntToDoubleFunction;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$IntToDoubleFunction$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$IntToDoubleFunction$-V-WRP;-><init>(Ljava/util/function/IntToDoubleFunction;)V

    return-object v0
.end method


# virtual methods
.method public synthetic applyAsDouble(I)D
    .locals 2

    iget-object v0, p0, L$r8$wrapper$java$util$function$IntToDoubleFunction$-V-WRP;->wrappedValue:Ljava/util/function/IntToDoubleFunction;

    invoke-interface {v0, p1}, Ljava/util/function/IntToDoubleFunction;->applyAsDouble(I)D

    move-result-wide v0

    return-wide v0
.end method
