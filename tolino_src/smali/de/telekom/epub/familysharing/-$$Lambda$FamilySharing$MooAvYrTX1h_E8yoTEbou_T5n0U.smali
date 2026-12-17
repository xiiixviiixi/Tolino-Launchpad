.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;

    invoke-direct {v0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;-><init>()V

    sput-object v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;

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

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->lambda$syncSharedContent$4(Ljava/util/List;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
