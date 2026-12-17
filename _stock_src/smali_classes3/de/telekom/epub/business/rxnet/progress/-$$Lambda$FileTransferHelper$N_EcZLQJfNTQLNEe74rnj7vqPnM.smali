.class public final synthetic Lde/telekom/epub/business/rxnet/progress/-$$Lambda$FileTransferHelper$N_EcZLQJfNTQLNEe74rnj7vqPnM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/rxnet/progress/-$$Lambda$FileTransferHelper$N_EcZLQJfNTQLNEe74rnj7vqPnM;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/progress/-$$Lambda$FileTransferHelper$N_EcZLQJfNTQLNEe74rnj7vqPnM;->f$0:Ljava/lang/String;

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-static {v0, p1}, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->lambda$N_EcZLQJfNTQLNEe74rnj7vqPnM(Ljava/lang/String;Lokhttp3/ResponseBody;)V

    return-void
.end method
