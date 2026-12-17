.class public final synthetic Lde/telekom/epub/business/-$$Lambda$Download$8lQ1wLDfIMYeFOXedwgM_FsrGis;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$Download$8lQ1wLDfIMYeFOXedwgM_FsrGis;->f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$Download$8lQ1wLDfIMYeFOXedwgM_FsrGis;->f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lde/telekom/epub/business/Download;->lambda$8lQ1wLDfIMYeFOXedwgM_FsrGis(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V

    return-void
.end method
