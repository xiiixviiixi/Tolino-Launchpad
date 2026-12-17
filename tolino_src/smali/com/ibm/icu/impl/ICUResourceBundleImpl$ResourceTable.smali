.class Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;
.super Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceContainer;
.source "ICUResourceBundleImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/ICUResourceBundleImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ResourceTable"
.end annotation


# direct methods
.method constructor <init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V
    .locals 0

    .line 208
    invoke-direct/range {p0 .. p5}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceContainer;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    .line 209
    invoke-virtual {p1, p4}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->getTable(I)Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->value:Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;

    .line 210
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->createLookupCache()V

    return-void
.end method


# virtual methods
.method protected getKey(I)Ljava/lang/String;
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->value:Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;->getKey(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getTableResource(I)I
    .locals 0

    .line 184
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->getContainerResource(I)I

    move-result p1

    return p1
.end method

.method protected getTableResource(Ljava/lang/String;)I
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->value:Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;->getTableResource(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method protected handleGetImpl(ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[Z)Lcom/ibm/icu/util/UResourceBundle;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            "[Z)",
            "Lcom/ibm/icu/util/UResourceBundle;"
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->value:Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;->getKey(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    move-object v1, p0

    move v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 204
    invoke-virtual/range {v1 .. v6}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->createBundleObject(ILjava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    return-object p1

    .line 202
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method protected handleGetImpl(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[I[Z)Lcom/ibm/icu/util/UResourceBundle;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            "[I[Z)",
            "Lcom/ibm/icu/util/UResourceBundle;"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->value:Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;->findTableItem(Ljava/lang/CharSequence;)I

    move-result v2

    if-eqz p4, :cond_0

    const/4 v0, 0x0

    .line 191
    aput v2, p4, v0

    :cond_0
    if-gez v2, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p5

    .line 196
    invoke-virtual/range {v1 .. v6}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->createBundleObject(ILjava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    return-object p1
.end method

.method protected handleKeySet()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 173
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 174
    iget-object v1, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;->value:Lcom/ibm/icu/impl/ICUResourceBundleReader$Container;

    check-cast v1, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;

    const/4 v2, 0x0

    .line 175
    :goto_0
    invoke-virtual {v1}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;->getSize()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 176
    invoke-virtual {v1, v2}, Lcom/ibm/icu/impl/ICUResourceBundleReader$Table;->getKey(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
