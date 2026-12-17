.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$1zfcllZNJolC97JOSLjWQ8zRV_0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

.field public final synthetic f$1:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$1zfcllZNJolC97JOSLjWQ8zRV_0;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iput-object p2, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$1zfcllZNJolC97JOSLjWQ8zRV_0;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$1zfcllZNJolC97JOSLjWQ8zRV_0;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iget-object v1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$1zfcllZNJolC97JOSLjWQ8zRV_0;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DeliverableTransferManager;->lambda$1zfcllZNJolC97JOSLjWQ8zRV_0(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V

    return-void
.end method
