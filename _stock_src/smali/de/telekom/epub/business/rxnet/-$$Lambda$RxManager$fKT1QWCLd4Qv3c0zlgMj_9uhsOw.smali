.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$fKT1QWCLd4Qv3c0zlgMj_9uhsOw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$fKT1QWCLd4Qv3c0zlgMj_9uhsOw;->f$0:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-boolean v0, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$fKT1QWCLd4Qv3c0zlgMj_9uhsOw;->f$0:Z

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lde/telekom/epub/business/rxnet/RxManager;->lambda$authFlow$7(ZLjava/lang/Throwable;)V

    return-void
.end method
