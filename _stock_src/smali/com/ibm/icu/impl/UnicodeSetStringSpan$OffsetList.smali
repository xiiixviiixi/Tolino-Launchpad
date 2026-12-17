.class Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;
.super Ljava/lang/Object;
.source "UnicodeSetStringSpan.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/UnicodeSetStringSpan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "OffsetList"
.end annotation


# instance fields
.field private length:I

.field private list:[Z

.field private start:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 843
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [Z

    .line 844
    iput-object v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    return-void
.end method


# virtual methods
.method public addOffset(I)V
    .locals 2

    .line 885
    iget v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    add-int/2addr v0, p1

    .line 886
    iget-object p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    array-length v1, p1

    if-lt v0, v1, :cond_0

    .line 887
    array-length p1, p1

    sub-int/2addr v0, p1

    .line 889
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 890
    iget p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    return-void
.end method

.method public clear()V
    .locals 3

    .line 855
    iget-object v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    array-length v0, v0

    :goto_0
    add-int/lit8 v1, v0, -0x1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    .line 856
    iget-object v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    aput-boolean v2, v0, v1

    move v0, v1

    goto :goto_0

    .line 858
    :cond_0
    iput v2, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    iput v2, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    return-void
.end method

.method public containsOffset(I)Z
    .locals 2

    .line 895
    iget v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    add-int/2addr v0, p1

    .line 896
    iget-object p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    array-length v1, p1

    if-lt v0, v1, :cond_0

    .line 897
    array-length p1, p1

    sub-int/2addr v0, p1

    .line 899
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    aget-boolean p1, p1, v0

    return p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 862
    iget v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public popMinimum()I
    .locals 5

    .line 907
    iget v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 908
    iget-object v1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    array-length v2, v1

    const/4 v3, 0x0

    if-ge v0, v2, :cond_1

    .line 909
    aget-boolean v2, v1, v0

    if-eqz v2, :cond_0

    .line 910
    aput-boolean v3, v1, v0

    .line 911
    iget v1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    .line 912
    iget v1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    sub-int v1, v0, v1

    .line 913
    iput v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    return v1

    .line 921
    :cond_1
    array-length v0, v1

    iget v1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 923
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    aget-boolean v4, v2, v1

    if-nez v4, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 926
    :cond_2
    aput-boolean v3, v2, v1

    .line 927
    iget v2, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    .line 928
    iput v1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    add-int/2addr v0, v1

    return v0
.end method

.method public setMaxLength(I)V
    .locals 1

    .line 848
    iget-object v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    array-length v0, v0

    if-le p1, v0, :cond_0

    .line 849
    new-array p1, p1, [Z

    iput-object p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    .line 851
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->clear()V

    return-void
.end method

.method public shift(I)V
    .locals 2

    .line 871
    iget v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    add-int/2addr v0, p1

    .line 872
    iget-object p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    array-length v1, p1

    if-lt v0, v1, :cond_0

    .line 873
    array-length p1, p1

    sub-int/2addr v0, p1

    .line 875
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->list:[Z

    aget-boolean v1, p1, v0

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 876
    aput-boolean v1, p1, v0

    .line 877
    iget p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->length:I

    .line 879
    :cond_1
    iput v0, p0, Lcom/ibm/icu/impl/UnicodeSetStringSpan$OffsetList;->start:I

    return-void
.end method
