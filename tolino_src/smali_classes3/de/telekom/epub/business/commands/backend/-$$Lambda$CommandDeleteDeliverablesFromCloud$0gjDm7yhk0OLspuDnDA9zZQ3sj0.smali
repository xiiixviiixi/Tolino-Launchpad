.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandDeleteDeliverablesFromCloud$0gjDm7yhk0OLspuDnDA9zZQ3sj0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandDeleteDeliverablesFromCloud$0gjDm7yhk0OLspuDnDA9zZQ3sj0;->f$0:Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;

    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandDeleteDeliverablesFromCloud$0gjDm7yhk0OLspuDnDA9zZQ3sj0;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandDeleteDeliverablesFromCloud$0gjDm7yhk0OLspuDnDA9zZQ3sj0;->f$0:Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;

    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandDeleteDeliverablesFromCloud$0gjDm7yhk0OLspuDnDA9zZQ3sj0;->f$1:Ljava/util/List;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/business/commands/backend/CommandDeleteDeliverablesFromCloud;->lambda$execute$0$CommandDeleteDeliverablesFromCloud(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method
