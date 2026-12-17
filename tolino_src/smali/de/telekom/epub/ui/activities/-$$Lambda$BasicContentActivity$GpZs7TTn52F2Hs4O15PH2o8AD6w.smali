.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Lio/reactivex/rxjava3/functions/Consumer;

.field public final synthetic f$4:Lio/reactivex/rxjava3/functions/Consumer;

.field public final synthetic f$5:Lio/reactivex/rxjava3/functions/Action;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;ILjava/util/List;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$1:I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$2:Ljava/util/List;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$3:Lio/reactivex/rxjava3/functions/Consumer;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$4:Lio/reactivex/rxjava3/functions/Consumer;

    iput-object p6, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$5:Lio/reactivex/rxjava3/functions/Action;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$1:I

    iget-object v2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$2:Ljava/util/List;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$3:Lio/reactivex/rxjava3/functions/Consumer;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$4:Lio/reactivex/rxjava3/functions/Consumer;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;->f$5:Lio/reactivex/rxjava3/functions/Action;

    move-object v6, p1

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/BasicContentActivity;->lambda$startBulkAction$12$BasicContentActivity(ILjava/util/List;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Ljava/lang/Boolean;)V

    return-void
.end method
