.class Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;
.super Ljava/lang/Object;
.source "ICUResourceBundleReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/ICUResourceBundleReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Container"
.end annotation


# instance fields
.field protected itemsOffset:I

.field protected reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

.field protected size:I


# direct methods
.method constructor <init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;)V
    .locals 0

    .line 757
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 758
    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    return-void
.end method


# virtual methods
.method protected getContainer16Resource(I)I
    .locals 3

    if-ltz p1, :cond_1

    .line 745
    iget v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->size:I

    if-gt v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x60000000

    .line 748
    iget-object v1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    invoke-static {v1}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->access$000(Lcom/ibm/icu/impl/ICUResourceBundleReader;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->itemsOffset:I

    add-int/2addr v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    or-int/2addr p1, v0

    return p1

    :cond_1
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method protected getContainer32Resource(I)I
    .locals 2

    if-ltz p1, :cond_1

    .line 752
    iget v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->size:I

    if-gt v0, p1, :cond_0

    goto :goto_0

    .line 755
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    iget v1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->itemsOffset:I

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr v1, p1

    invoke-static {v0, v1}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->access$100(Lcom/ibm/icu/impl/ICUResourceBundleReader;I)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method getContainerResource(I)I
    .locals 0

    const/4 p1, -0x1

    return p1
.end method

.method getSize()I
    .locals 1

    .line 739
    iget v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;->size:I

    return v0
.end method
