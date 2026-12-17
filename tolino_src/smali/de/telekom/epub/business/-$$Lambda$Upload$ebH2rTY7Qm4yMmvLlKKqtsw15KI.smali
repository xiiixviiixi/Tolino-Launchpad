.class public final synthetic Lde/telekom/epub/business/-$$Lambda$Upload$ebH2rTY7Qm4yMmvLlKKqtsw15KI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$Upload$ebH2rTY7Qm4yMmvLlKKqtsw15KI;->f$0:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$Upload$ebH2rTY7Qm4yMmvLlKKqtsw15KI;->f$0:Lde/telekom/epub/business/TransferHandle;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lde/telekom/epub/business/Upload;->lambda$ebH2rTY7Qm4yMmvLlKKqtsw15KI(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;

    move-result-object p1

    return-object p1
.end method
