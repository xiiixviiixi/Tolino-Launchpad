.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$ikOCq9rtNY-5B6NljPx8guLjmcI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/TokenManager;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/TokenManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$ikOCq9rtNY-5B6NljPx8guLjmcI;->f$0:Lde/telekom/epub/business/TokenManager;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$ikOCq9rtNY-5B6NljPx8guLjmcI;->f$0:Lde/telekom/epub/business/TokenManager;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lde/telekom/epub/business/rxnet/RxManager;->lambda$authFlow$5(Lde/telekom/epub/business/TokenManager;Ljava/lang/Integer;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
