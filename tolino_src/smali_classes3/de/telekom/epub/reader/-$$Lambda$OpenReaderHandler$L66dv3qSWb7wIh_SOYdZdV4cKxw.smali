.class public final synthetic Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

.field public final synthetic f$1:Lde/telekom/epub/lcp/LcpErrorHandler;

.field public final synthetic f$2:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p2, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$1:Lde/telekom/epub/lcp/LcpErrorHandler;

    iput-object p3, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$2:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    iput-object p4, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$1:Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object v2, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$2:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    iget-object v3, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;->f$3:Landroid/content/Context;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, v3, p1}, Lde/telekom/epub/reader/OpenReaderHandler;->lambda$getOpeningIntent$0(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Ljava/lang/Boolean;)V

    return-void
.end method
