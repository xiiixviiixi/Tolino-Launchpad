.class public final synthetic L$r8$wrapper$java$util$function$ObjLongConsumer$-V-WRP;
.super Ljava/lang/Object;
.source "ObjLongConsumer.java"

# interfaces
.implements Lj$/util/function/ObjLongConsumer;


# instance fields
.field final synthetic wrappedValue:Ljava/util/function/ObjLongConsumer;


# direct methods
.method private synthetic constructor <init>(Ljava/util/function/ObjLongConsumer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L$r8$wrapper$java$util$function$ObjLongConsumer$-V-WRP;->wrappedValue:Ljava/util/function/ObjLongConsumer;

    return-void
.end method

.method public static synthetic convert(Ljava/util/function/ObjLongConsumer;)Lj$/util/function/ObjLongConsumer;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, L$r8$wrapper$java$util$function$ObjLongConsumer$-V-WRP;

    invoke-direct {v0, p0}, L$r8$wrapper$java$util$function$ObjLongConsumer$-V-WRP;-><init>(Ljava/util/function/ObjLongConsumer;)V

    return-object v0
.end method


# virtual methods
.method public synthetic accept(Ljava/lang/Object;J)V
    .locals 1

    iget-object v0, p0, L$r8$wrapper$java$util$function$ObjLongConsumer$-V-WRP;->wrappedValue:Ljava/util/function/ObjLongConsumer;

    invoke-interface {v0, p1, p2, p3}, Ljava/util/function/ObjLongConsumer;->accept(Ljava/lang/Object;J)V

    return-void
.end method
