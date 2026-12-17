.class public Lcom/ibm/icu/util/UResourceBundleIterator;
.super Ljava/lang/Object;
.source "UResourceBundleIterator.java"


# instance fields
.field private bundle:Lcom/ibm/icu/util/UResourceBundle;

.field private index:I

.field private size:I


# direct methods
.method public constructor <init>(Lcom/ibm/icu/util/UResourceBundle;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->index:I

    .line 39
    iput v0, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->size:I

    .line 48
    iput-object p1, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->bundle:Lcom/ibm/icu/util/UResourceBundle;

    .line 49
    invoke-virtual {p1}, Lcom/ibm/icu/util/UResourceBundle;->getSize()I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->size:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 93
    iget v0, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->index:I

    iget v1, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->size:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Lcom/ibm/icu/util/UResourceBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 59
    iget v0, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->index:I

    iget v1, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->size:I

    if-ge v0, v1, :cond_0

    .line 60
    iget-object v1, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->bundle:Lcom/ibm/icu/util/UResourceBundle;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->index:I

    invoke-virtual {v1, v0}, Lcom/ibm/icu/util/UResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    return-object v0

    .line 62
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public nextString()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/NoSuchElementException;,
            Lcom/ibm/icu/util/UResourceTypeMismatchException;
        }
    .end annotation

    .line 72
    iget v0, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->index:I

    iget v1, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->size:I

    if-ge v0, v1, :cond_0

    .line 73
    iget-object v1, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->bundle:Lcom/ibm/icu/util/UResourceBundle;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->index:I

    invoke-virtual {v1, v0}, Lcom/ibm/icu/util/UResourceBundle;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 75
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 84
    iput v0, p0, Lcom/ibm/icu/util/UResourceBundleIterator;->index:I

    return-void
.end method
