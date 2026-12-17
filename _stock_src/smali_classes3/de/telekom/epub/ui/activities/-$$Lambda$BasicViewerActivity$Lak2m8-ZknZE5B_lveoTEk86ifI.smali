.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$Lak2m8-ZknZE5B_lveoTEk86ifI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$Lak2m8-ZknZE5B_lveoTEk86ifI;->f$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$Lak2m8-ZknZE5B_lveoTEk86ifI;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$Lak2m8-ZknZE5B_lveoTEk86ifI;->f$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$Lak2m8-ZknZE5B_lveoTEk86ifI;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lambda$refreshDeliverableRecos$0$BasicViewerActivity(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
