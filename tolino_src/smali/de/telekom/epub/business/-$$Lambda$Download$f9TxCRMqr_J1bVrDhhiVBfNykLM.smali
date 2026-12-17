.class public final synthetic Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lde/telekom/epub/business/HttpTransferManager;

.field public final synthetic f$4:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p2, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$1:Ljava/io/File;

    iput-object p3, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$2:Ljava/io/File;

    iput-object p4, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$3:Lde/telekom/epub/business/HttpTransferManager;

    iput-object p5, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$4:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$0:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$1:Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$2:Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$3:Lde/telekom/epub/business/HttpTransferManager;

    iget-object v4, p0, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;->f$4:Lde/telekom/epub/business/TransferHandle;

    move-object v5, p1

    check-cast v5, Lde/telekom/epub/persistence/db/DownloadInfo;

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/Download;->lambda$f9TxCRMqr_J1bVrDhhiVBfNykLM(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/persistence/db/DownloadInfo;)Lio/reactivex/rxjava3/core/CompletableSource;

    move-result-object p1

    return-object p1
.end method
