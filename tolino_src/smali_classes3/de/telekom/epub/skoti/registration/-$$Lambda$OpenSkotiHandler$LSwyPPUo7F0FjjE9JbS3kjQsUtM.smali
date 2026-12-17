.class public final synthetic Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$LSwyPPUo7F0FjjE9JbS3kjQsUtM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/listener/BusinessServiceListener;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$LSwyPPUo7F0FjjE9JbS3kjQsUtM;->f$0:Lde/telekom/epub/business/listener/BusinessServiceListener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$LSwyPPUo7F0FjjE9JbS3kjQsUtM;->f$0:Lde/telekom/epub/business/listener/BusinessServiceListener;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->lambda$startSync$9(Lde/telekom/epub/business/listener/BusinessServiceListener;Ljava/lang/Boolean;)V

    return-void
.end method
