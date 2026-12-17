.class public final synthetic Lde/telekom/epub/business/-$$Lambda$Download$AIXZfmUJ7JQHZdrPc9hVW-aNuQo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/HttpTransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/HttpTransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$Download$AIXZfmUJ7JQHZdrPc9hVW-aNuQo;->f$0:Lde/telekom/epub/business/HttpTransferHandle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$Download$AIXZfmUJ7JQHZdrPc9hVW-aNuQo;->f$0:Lde/telekom/epub/business/HttpTransferHandle;

    invoke-static {v0}, Lde/telekom/epub/business/Download;->lambda$AIXZfmUJ7JQHZdrPc9hVW-aNuQo(Lde/telekom/epub/business/HttpTransferHandle;)V

    return-void
.end method
