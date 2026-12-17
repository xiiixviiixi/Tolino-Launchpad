.class public final synthetic Lde/telekom/epub/business/-$$Lambda$BookFileTracker$GSpEp_KlDyburab0A5pnV3t17kY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/BookFileTracker;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/BookFileTracker;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$BookFileTracker$GSpEp_KlDyburab0A5pnV3t17kY;->f$0:Lde/telekom/epub/business/BookFileTracker;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$BookFileTracker$GSpEp_KlDyburab0A5pnV3t17kY;->f$0:Lde/telekom/epub/business/BookFileTracker;

    check-cast p1, Lde/telekom/epub/business/BookFileTracker$Event;

    invoke-static {v0, p1}, Lde/telekom/epub/business/BookFileTracker;->lambda$GSpEp_KlDyburab0A5pnV3t17kY(Lde/telekom/epub/business/BookFileTracker;Lde/telekom/epub/business/BookFileTracker$Event;)V

    return-void
.end method
