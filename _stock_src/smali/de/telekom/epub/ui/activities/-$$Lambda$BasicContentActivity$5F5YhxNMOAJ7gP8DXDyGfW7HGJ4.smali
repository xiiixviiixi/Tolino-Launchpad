.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/lang/Runnable;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;->f$1:Ljava/lang/Runnable;

    iput p3, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;->f$1:Ljava/lang/Runnable;

    iget v2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;->f$2:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->lambda$startBulkAction$9$BasicContentActivity(Ljava/lang/Runnable;I)V

    return-void
.end method
