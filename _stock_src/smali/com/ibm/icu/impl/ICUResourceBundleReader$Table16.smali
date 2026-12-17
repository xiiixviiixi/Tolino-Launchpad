.class final Lcom/ibm/icu/impl/ICUResourceBundleReader$Table16;
.super Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;
.source "ICUResourceBundleReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/ICUResourceBundleReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Table16"
.end annotation


# direct methods
.method constructor <init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;I)V
    .locals 0

    .line 844
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;)V

    .line 845
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->access$800(Lcom/ibm/icu/impl/ICUResourceBundleReader;I)[C

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table16;->keyOffsets:[C

    .line 846
    iget-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table16;->keyOffsets:[C

    array-length p1, p1

    iput p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table16;->size:I

    add-int/lit8 p2, p2, 0x1

    .line 847
    iget p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table16;->size:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table16;->itemsOffset:I

    return-void
.end method


# virtual methods
.method getContainerResource(I)I
    .locals 0

    .line 841
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table16;->getContainer16Resource(I)I

    move-result p1

    return p1
.end method
