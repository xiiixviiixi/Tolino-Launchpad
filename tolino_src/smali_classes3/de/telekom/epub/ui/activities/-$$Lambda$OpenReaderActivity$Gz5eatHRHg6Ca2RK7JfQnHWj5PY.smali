.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$Gz5eatHRHg6Ca2RK7JfQnHWj5PY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

.field public final synthetic f$1:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$Gz5eatHRHg6Ca2RK7JfQnHWj5PY;->f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$Gz5eatHRHg6Ca2RK7JfQnHWj5PY;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$Gz5eatHRHg6Ca2RK7JfQnHWj5PY;->f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$Gz5eatHRHg6Ca2RK7JfQnHWj5PY;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    check-cast p1, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->lambda$startDownload$0$OpenReaderActivity(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)V

    return-void
.end method
