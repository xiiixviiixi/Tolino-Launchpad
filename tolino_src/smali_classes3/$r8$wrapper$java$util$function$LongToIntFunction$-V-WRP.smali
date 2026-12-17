.class public final synthetic L$r8$wrapper$java$util$function$LongToIntFunction$-V-WRP;
.super Ljava/lang/Object;
.source "LongToIntFunction.java"

# interfaces
.implements Lj$/util/function/LongToIntFunction;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/LongToIntFunction;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/LongToIntFunction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$LongToIntFunction$-V-WRP;->wrappedValue:Ljava/util/function/LongToIntFunction;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/LongToIntFunction;)Lj$/util/function/LongToIntFunction;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$LongToIntFunction$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$LongToIntFunction$-V-WRP;-><init>(Ljava/util/function/LongToIntFunction;)V

    return-object v0
.end method


# virtual methods
.method public synthetic applyAsInt(J)I
    .locals 1

    iget-object v0, p0, L$r8$wrapper$java$util$function$LongToIntFunction$-V-WRP;->wrappedValue:Ljava/util/function/LongToIntFunction;

    invoke-interface {v0, p1, p2}, Ljava/util/function/LongToIntFunction;->applyAsInt(J)I

    move-result p1

    return p1
.end method
