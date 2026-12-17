.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, v3, p1}, Lde/telekom/epub/business/rxnet/RxManager;->lambda$loginWithAuthorizationCode$10(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
