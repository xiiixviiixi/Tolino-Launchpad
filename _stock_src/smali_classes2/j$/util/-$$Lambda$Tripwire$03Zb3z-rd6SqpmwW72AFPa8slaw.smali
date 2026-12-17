.class public final synthetic Lj$/util/-$$Lambda$Tripwire$03Zb3z-rd6SqpmwW72AFPa8slaw;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/security/PrivilegedAction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/-$$Lambda$Tripwire$03Zb3z-rd6SqpmwW72AFPa8slaw;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/-$$Lambda$Tripwire$03Zb3z-rd6SqpmwW72AFPa8slaw;

    invoke-direct {v0}, Lj$/util/-$$Lambda$Tripwire$03Zb3z-rd6SqpmwW72AFPa8slaw;-><init>()V

    sput-object v0, Lj$/util/-$$Lambda$Tripwire$03Zb3z-rd6SqpmwW72AFPa8slaw;->INSTANCE:Lj$/util/-$$Lambda$Tripwire$03Zb3z-rd6SqpmwW72AFPa8slaw;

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

    invoke-static {}, Lj$/util/Tripwire;->lambda$static$0()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
