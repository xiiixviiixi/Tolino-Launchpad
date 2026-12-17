.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;-><init>()V

    sput-object v0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;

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

    invoke-static {p1}, Lde/telekom/epub/business/rxnet/RxManager;->lambda$handleOngoingLogin$2(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
