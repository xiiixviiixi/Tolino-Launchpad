.class public final synthetic L$r8$wrapper$java$util$function$DoubleFunction$-V-WRP;
.super Ljava/lang/Object;
.source "DoubleFunction.java"

# interfaces
.implements Lj$/util/function/DoubleFunction;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/DoubleFunction;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/DoubleFunction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$DoubleFunction$-V-WRP;->wrappedValue:Ljava/util/function/DoubleFunction;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/DoubleFunction;)Lj$/util/function/DoubleFunction;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$DoubleFunction$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$DoubleFunction$-V-WRP;-><init>(Ljava/util/function/DoubleFunction;)V

    return-object v0
.end method


# virtual methods
.method public synthetic apply(D)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, L$r8$wrapper$java$util$function$DoubleFunction$-V-WRP;->wrappedValue:Ljava/util/function/DoubleFunction;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleFunction;->apply(D)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
