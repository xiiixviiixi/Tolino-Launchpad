.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$MkHGXif6ITGkWM7Izjy5urrka3Q;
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

    iput-boolean p1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$MkHGXif6ITGkWM7Izjy5urrka3Q;->f$0:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-boolean v0, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$MkHGXif6ITGkWM7Izjy5urrka3Q;->f$0:Z

    check-cast p1, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;

    invoke-static {v0, p1}, Lde/telekom/epub/business/rxnet/RxManager;->lambda$loginWithAuthorizationCode$11(ZLde/telekom/epub/business/rxnet/auth/AccessTokenResult;)V

    return-void
.end method
