.class public final synthetic Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/DoublePredicate;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/DoublePredicate;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/DoublePredicate;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->wrappedValue:Ljava/util/function/DoublePredicate;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/DoublePredicate;)Lj$/util/function/DoublePredicate;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    instance-of v0, p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-WRP;

    if-eqz v0, :cond_1

    check-cast p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-WRP;

    iget-object p0, p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-WRP;->wrappedValue:Lj$/util/function/DoublePredicate;

    return-object p0

    :cond_1
    new-instance v0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;

    invoke-direct {v0, p0}, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;-><init>(Ljava/util/function/DoublePredicate;)V

    return-object v0
.end method


# virtual methods
.method public synthetic and(Lj$/util/function/DoublePredicate;)Lj$/util/function/DoublePredicate;
    .locals 1

    iget-object v0, p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->wrappedValue:Ljava/util/function/DoublePredicate;

    invoke-static {p1}, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-WRP;->convert(Lj$/util/function/DoublePredicate;)Ljava/util/function/DoublePredicate;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/DoublePredicate;->and(Ljava/util/function/DoublePredicate;)Ljava/util/function/DoublePredicate;

    move-result-object p1

    invoke-static {p1}, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->convert(Ljava/util/function/DoublePredicate;)Lj$/util/function/DoublePredicate;

    move-result-object p1

    return-object p1
.end method

.method public synthetic negate()Lj$/util/function/DoublePredicate;
    .locals 1

    iget-object v0, p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->wrappedValue:Ljava/util/function/DoublePredicate;

    invoke-interface {v0}, Ljava/util/function/DoublePredicate;->negate()Ljava/util/function/DoublePredicate;

    move-result-object v0

    invoke-static {v0}, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->convert(Ljava/util/function/DoublePredicate;)Lj$/util/function/DoublePredicate;

    move-result-object v0

    return-object v0
.end method

.method public synthetic or(Lj$/util/function/DoublePredicate;)Lj$/util/function/DoublePredicate;
    .locals 1

    iget-object v0, p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->wrappedValue:Ljava/util/function/DoublePredicate;

    invoke-static {p1}, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-WRP;->convert(Lj$/util/function/DoublePredicate;)Ljava/util/function/DoublePredicate;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/DoublePredicate;->or(Ljava/util/function/DoublePredicate;)Ljava/util/function/DoublePredicate;

    move-result-object p1

    invoke-static {p1}, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->convert(Ljava/util/function/DoublePredicate;)Lj$/util/function/DoublePredicate;

    move-result-object p1

    return-object p1
.end method

.method public synthetic test(D)Z
    .locals 1

    iget-object v0, p0, Lj$/$r8$wrapper$java$util$function$DoublePredicate$-V-WRP;->wrappedValue:Ljava/util/function/DoublePredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoublePredicate;->test(D)Z

    move-result p1

    return p1
.end method
