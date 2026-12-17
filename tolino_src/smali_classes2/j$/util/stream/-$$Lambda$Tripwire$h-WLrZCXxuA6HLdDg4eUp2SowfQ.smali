.class public final synthetic Lj$/util/stream/-$$Lambda$Tripwire$h-WLrZCXxuA6HLdDg4eUp2SowfQ;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/security/PrivilegedAction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$Tripwire$h-WLrZCXxuA6HLdDg4eUp2SowfQ;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$Tripwire$h-WLrZCXxuA6HLdDg4eUp2SowfQ;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$Tripwire$h-WLrZCXxuA6HLdDg4eUp2SowfQ;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$Tripwire$h-WLrZCXxuA6HLdDg4eUp2SowfQ;->INSTANCE:Lj$/util/stream/-$$Lambda$Tripwire$h-WLrZCXxuA6HLdDg4eUp2SowfQ;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lj$/util/stream/Tripwire;->lambda$static$0()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
