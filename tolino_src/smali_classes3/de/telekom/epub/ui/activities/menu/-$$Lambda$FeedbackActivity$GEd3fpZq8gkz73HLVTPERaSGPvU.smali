.class public final synthetic Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$GEd3fpZq8gkz73HLVTPERaSGPvU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/menu/FeedbackActivity;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$GEd3fpZq8gkz73HLVTPERaSGPvU;->f$0:Lde/telekom/epub/ui/activities/menu/FeedbackActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$GEd3fpZq8gkz73HLVTPERaSGPvU;->f$0:Lde/telekom/epub/ui/activities/menu/FeedbackActivity;

    check-cast p1, Lretrofit2/Response;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lambda$handleSendingOfFeedback$10$FeedbackActivity(Lretrofit2/Response;)V

    return-void
.end method
