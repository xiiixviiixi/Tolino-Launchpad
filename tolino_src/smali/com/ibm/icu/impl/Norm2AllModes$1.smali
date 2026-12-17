.class final Lcom/ibm/icu/impl/Norm2AllModes$1;
.super Lcom/ibm/icu/impl/SoftCache;
.source "Norm2AllModes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/Norm2AllModes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/ibm/icu/impl/SoftCache<",
        "Ljava/lang/String;",
        "Lcom/ibm/icu/impl/Norm2AllModes;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 328
    invoke-direct {p0}, Lcom/ibm/icu/impl/SoftCache;-><init>()V

    return-void
.end method


# virtual methods
.method protected createInstance(Ljava/lang/String;Ljava/io/InputStream;)Lcom/ibm/icu/impl/Norm2AllModes;
    .locals 2

    if-nez p2, :cond_0

    .line 332
    new-instance p2, Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-direct {p2}, Lcom/ibm/icu/impl/Normalizer2Impl;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data/icudt48b/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".nrm"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ibm/icu/impl/Normalizer2Impl;->load(Ljava/lang/String;)Lcom/ibm/icu/impl/Normalizer2Impl;

    move-result-object p1

    goto :goto_0

    .line 334
    :cond_0
    new-instance p1, Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-direct {p1}, Lcom/ibm/icu/impl/Normalizer2Impl;-><init>()V

    invoke-virtual {p1, p2}, Lcom/ibm/icu/impl/Normalizer2Impl;->load(Ljava/io/InputStream;)Lcom/ibm/icu/impl/Normalizer2Impl;

    move-result-object p1

    .line 336
    :goto_0
    new-instance p2, Lcom/ibm/icu/impl/Norm2AllModes;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lcom/ibm/icu/impl/Norm2AllModes;-><init>(Lcom/ibm/icu/impl/Normalizer2Impl;Lcom/ibm/icu/impl/Norm2AllModes$1;)V

    return-object p2
.end method

.method protected bridge synthetic createInstance(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 328
    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/io/InputStream;

    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/impl/Norm2AllModes$1;->createInstance(Ljava/lang/String;Ljava/io/InputStream;)Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object p1

    return-object p1
.end method
