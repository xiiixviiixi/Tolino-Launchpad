.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$05VMTm1r8aSm21G_lfN1IhiRfNY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/TokenManager;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/TokenManager;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$05VMTm1r8aSm21G_lfN1IhiRfNY;->f$0:Lde/telekom/epub/business/TokenManager;

    iput-boolean p2, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$05VMTm1r8aSm21G_lfN1IhiRfNY;->f$1:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$05VMTm1r8aSm21G_lfN1IhiRfNY;->f$0:Lde/telekom/epub/business/TokenManager;

    iget-boolean v1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$05VMTm1r8aSm21G_lfN1IhiRfNY;->f$1:Z

    check-cast p1, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/rxnet/RxManager;->lambda$authFlow$6(Lde/telekom/epub/business/TokenManager;ZLde/telekom/epub/business/rxnet/auth/AccessTokenResult;)V

    return-void
.end method
