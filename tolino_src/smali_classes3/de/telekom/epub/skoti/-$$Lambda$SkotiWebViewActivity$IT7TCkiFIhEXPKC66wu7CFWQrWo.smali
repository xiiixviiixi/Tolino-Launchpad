.class public final synthetic Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$IT7TCkiFIhEXPKC66wu7CFWQrWo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$IT7TCkiFIhEXPKC66wu7CFWQrWo;->f$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    iput-boolean p2, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$IT7TCkiFIhEXPKC66wu7CFWQrWo;->f$1:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$IT7TCkiFIhEXPKC66wu7CFWQrWo;->f$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    iget-boolean v1, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$IT7TCkiFIhEXPKC66wu7CFWQrWo;->f$1:Z

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->lambda$reloadWebshopOnWakeUp$2$SkotiWebViewActivity(ZLjava/lang/Throwable;)V

    return-void
.end method
