.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;

    invoke-direct {v0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;-><init>()V

    sput-object v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->lambda$putNicknameBackend$15(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
