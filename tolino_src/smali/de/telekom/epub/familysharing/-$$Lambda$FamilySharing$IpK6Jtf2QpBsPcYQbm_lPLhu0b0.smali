.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;

    invoke-direct {v0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;-><init>()V

    sput-object v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lde/telekom/epub/business/models/familysharing/FamilyData;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->lambda$syncFamilyMembers$2(Lde/telekom/epub/business/models/familysharing/FamilyData;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
