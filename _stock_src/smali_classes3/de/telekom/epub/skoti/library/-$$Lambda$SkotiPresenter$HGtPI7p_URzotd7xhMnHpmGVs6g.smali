.class public final synthetic Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$HGtPI7p_URzotd7xhMnHpmGVs6g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

.field public final synthetic f$1:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$HGtPI7p_URzotd7xhMnHpmGVs6g;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    iput-object p2, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$HGtPI7p_URzotd7xhMnHpmGVs6g;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$HGtPI7p_URzotd7xhMnHpmGVs6g;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    iget-object v1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$HGtPI7p_URzotd7xhMnHpmGVs6g;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->lambda$checkValidityOpenBook$12$SkotiPresenter(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Boolean;)V

    return-void
.end method
