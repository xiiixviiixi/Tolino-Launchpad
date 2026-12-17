.class public final synthetic L$r8$wrapper$java$util$function$LongFunction$-V-WRP;
.super Ljava/lang/Object;
.source "LongFunction.java"

# interfaces
.implements Lj$/util/function/LongFunction;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/LongFunction;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/LongFunction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$LongFunction$-V-WRP;->wrappedValue:Ljava/util/function/LongFunction;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/LongFunction;)Lj$/util/function/LongFunction;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$LongFunction$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$LongFunction$-V-WRP;-><init>(Ljava/util/function/LongFunction;)V

    return-object v0
.end method


# virtual methods
.method public synthetic apply(J)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, L$r8$wrapper$java$util$function$LongFunction$-V-WRP;->wrappedValue:Ljava/util/function/LongFunction;

    invoke-interface {v0, p1, p2}, Ljava/util/function/LongFunction;->apply(J)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
