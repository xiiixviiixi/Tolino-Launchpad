.class public final synthetic L$r8$wrapper$java$util$function$DoubleBinaryOperator$-V-WRP;
.super Ljava/lang/Object;
.source "DoubleBinaryOperator.java"

# interfaces
.implements Lj$/util/function/DoubleBinaryOperator;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/DoubleBinaryOperator;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/DoubleBinaryOperator;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$DoubleBinaryOperator$-V-WRP;->wrappedValue:Ljava/util/function/DoubleBinaryOperator;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/DoubleBinaryOperator;)Lj$/util/function/DoubleBinaryOperator;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$DoubleBinaryOperator$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$DoubleBinaryOperator$-V-WRP;-><init>(Ljava/util/function/DoubleBinaryOperator;)V

    return-object v0
.end method


# virtual methods
.method public synthetic applyAsDouble(DD)D
    .locals 1

    iget-object v0, p0, L$r8$wrapper$java$util$function$DoubleBinaryOperator$-V-WRP;->wrappedValue:Ljava/util/function/DoubleBinaryOperator;

    invoke-interface {v0, p1, p2, p3, p4}, Ljava/util/function/DoubleBinaryOperator;->applyAsDouble(DD)D

    move-result-wide p1

    return-wide p1
.end method
