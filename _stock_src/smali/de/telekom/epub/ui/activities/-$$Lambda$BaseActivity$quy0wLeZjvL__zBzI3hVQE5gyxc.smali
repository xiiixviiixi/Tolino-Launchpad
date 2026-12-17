.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$quy0wLeZjvL__zBzI3hVQE5gyxc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$quy0wLeZjvL__zBzI3hVQE5gyxc;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$quy0wLeZjvL__zBzI3hVQE5gyxc;->f$0:Landroid/app/Activity;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->lambda$startDeliverableUpload$3(Landroid/app/Activity;Ljava/lang/Throwable;)V

    return-void
.end method
