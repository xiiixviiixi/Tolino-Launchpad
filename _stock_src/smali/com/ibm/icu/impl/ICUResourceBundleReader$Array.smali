.class final Lcom/ibm/icu/impl/ICUResourceBundleReader$Array;
.super Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;
.source "ICUResourceBundleReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/ICUResourceBundleReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Array"
.end annotation


# direct methods
.method constructor <init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;I)V
    .locals 0

    .line 766
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;)V

    .line 767
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->access$200(Lcom/ibm/icu/impl/ICUResourceBundleReader;I)I

    move-result p2

    .line 768
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->access$100(Lcom/ibm/icu/impl/ICUResourceBundleReader;I)I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Array;->size:I

    add-int/lit8 p2, p2, 0x4

    .line 769
    iput p2, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Array;->itemsOffset:I

    return-void
.end method


# virtual methods
.method getContainerResource(I)I
    .locals 0

    .line 763
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Array;->getContainer32Resource(I)I

    move-result p1

    return p1
.end method
