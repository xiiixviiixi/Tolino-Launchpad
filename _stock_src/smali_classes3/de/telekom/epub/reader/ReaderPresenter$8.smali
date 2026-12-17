.class Lde/telekom/epub/reader/ReaderPresenter$8;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->getKoboDrmEncryptionHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field correctedKoboDrmKeys:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 577
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$8;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private validifyDrmKeys(Ljava/util/Map;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 598
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 599
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 600
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 601
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 602
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getDecryptedFile([BLjava/lang/String;)[B
    .locals 0

    .line 610
    invoke-static {p2, p1}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptKoboDrmFileNative(Ljava/lang/String;[B)[B

    move-result-object p1

    return-object p1
.end method

.method public getEncryptionKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 582
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$8;->correctedKoboDrmKeys:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 583
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$8;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getKoboDrm()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/ReaderPresenter$8;->validifyDrmKeys(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$8;->correctedKoboDrmKeys:Ljava/util/Map;

    .line 585
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$8;->correctedKoboDrmKeys:Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 586
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 587
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$8;->correctedKoboDrmKeys:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method
