.class public final synthetic Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$kcGHgE-qFePhfhby2sOYWbnzfU0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$kcGHgE-qFePhfhby2sOYWbnzfU0;->f$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$kcGHgE-qFePhfhby2sOYWbnzfU0;->f$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    check-cast p1, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-virtual {v0, p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->lambda$reloadWebshopOnWakeUp$1$SkotiWebViewActivity(Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)V

    return-void
.end method
