.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$SSi6140VF8Vpx7xkLct7Lyc4PhU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$SSi6140VF8Vpx7xkLct7Lyc4PhU;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$SSi6140VF8Vpx7xkLct7Lyc4PhU;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$SSi6140VF8Vpx7xkLct7Lyc4PhU;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$SSi6140VF8Vpx7xkLct7Lyc4PhU;->f$1:Ljava/lang/Runnable;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->lambda$startBulkAction$7$BasicContentActivity(Ljava/lang/Runnable;Ljava/lang/Throwable;)V

    return-void
.end method
