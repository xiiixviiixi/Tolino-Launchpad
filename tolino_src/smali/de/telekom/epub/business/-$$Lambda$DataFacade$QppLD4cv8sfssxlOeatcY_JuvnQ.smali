.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;

    invoke-direct {v0}, Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;-><init>()V

    sput-object v0, Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$DataFacade$QppLD4cv8sfssxlOeatcY_JuvnQ;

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

    check-cast p1, Ljava/lang/Integer;

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->lambda$clearSkotiRoomDatabases$1(Ljava/lang/Integer;)V

    return-void
.end method
