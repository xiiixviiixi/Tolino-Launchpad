.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$sSsNacE8y_aUWp-JjE0wSOvK1so;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;


# direct methods
.method public synthetic constructor <init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$sSsNacE8y_aUWp-JjE0wSOvK1so;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$sSsNacE8y_aUWp-JjE0wSOvK1so;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    invoke-static {v0}, Lde/telekom/epub/business/DeliverableTransferManager;->lambda$sSsNacE8y_aUWp-JjE0wSOvK1so(Lio/reactivex/rxjava3/subjects/ReplaySubject;)V

    return-void
.end method
