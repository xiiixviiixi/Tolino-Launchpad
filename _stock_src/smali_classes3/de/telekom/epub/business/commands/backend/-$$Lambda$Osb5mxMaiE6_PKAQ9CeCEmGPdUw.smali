.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$Osb5mxMaiE6_PKAQ9CeCEmGPdUw;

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

    check-cast p1, Lretrofit2/Response;

    invoke-virtual {p1}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;

    return-object p1
.end method
