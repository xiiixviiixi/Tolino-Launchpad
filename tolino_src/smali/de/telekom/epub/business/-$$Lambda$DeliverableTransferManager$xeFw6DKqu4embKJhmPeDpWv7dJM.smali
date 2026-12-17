.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xeFw6DKqu4embKJhmPeDpWv7dJM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

.field public final synthetic f$1:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xeFw6DKqu4embKJhmPeDpWv7dJM;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iput-object p2, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xeFw6DKqu4embKJhmPeDpWv7dJM;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xeFw6DKqu4embKJhmPeDpWv7dJM;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iget-object v1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xeFw6DKqu4embKJhmPeDpWv7dJM;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0, v1}, Lde/telekom/epub/business/DeliverableTransferManager;->lambda$xeFw6DKqu4embKJhmPeDpWv7dJM(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
