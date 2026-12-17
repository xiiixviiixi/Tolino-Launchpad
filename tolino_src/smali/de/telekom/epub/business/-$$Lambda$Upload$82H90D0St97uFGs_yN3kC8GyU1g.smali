.class public final synthetic Lde/telekom/epub/business/-$$Lambda$Upload$82H90D0St97uFGs_yN3kC8GyU1g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$Upload$82H90D0St97uFGs_yN3kC8GyU1g;->f$0:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$Upload$82H90D0St97uFGs_yN3kC8GyU1g;->f$0:Lde/telekom/epub/business/TransferHandle;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lde/telekom/epub/business/Upload;->lambda$82H90D0St97uFGs_yN3kC8GyU1g(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V

    return-void
.end method
