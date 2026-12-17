.class public final synthetic Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lde/telekom/epub/business/beans/BeanDeliverable;

.field public final synthetic f$3:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$0:Ljava/io/File;

    iput-object p2, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$1:Ljava/io/File;

    iput-object p3, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$2:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p4, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$3:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$0:Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$1:Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$2:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v3, p0, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;->f$3:Lde/telekom/epub/business/TransferHandle;

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/business/Download;->lambda$TxTwzoAKs2P2NVW3hrr38_OZa_M(Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/TransferHandle;)V

    return-void
.end method
