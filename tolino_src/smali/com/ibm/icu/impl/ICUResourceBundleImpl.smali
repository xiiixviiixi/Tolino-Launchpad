.class Lcom/ibm/icu/impl/ICUResourceBundleImpl;
.super Lcom/ibm/icu/impl/ICUResourceBundle;
.source "ICUResourceBundleImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;,
        Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceArray;,
        Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceContainer;,
        Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceIntVector;,
        Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceString;,
        Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceInt;,
        Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceBinary;
    }
.end annotation


# direct methods
.method protected constructor <init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V
    .locals 0

    .line 21
    invoke-direct/range {p0 .. p5}, Lcom/ibm/icu/impl/ICUResourceBundle;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundle;)V

    return-void
.end method


# virtual methods
.method protected final createBundleObject(Ljava/lang/String;ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[Z)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            "[Z)",
            "Lcom/ibm/icu/impl/ICUResourceBundle;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    .line 29
    aput-boolean v0, p5, v0

    .line 31
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->resPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 32
    invoke-static {p2}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->RES_GET_TYPE(I)I

    move-result v1

    const/16 v2, 0xe

    if-eq v1, v2, :cond_2

    packed-switch v1, :pswitch_data_0

    .line 55
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The resource type is unknown"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 49
    :pswitch_0
    new-instance p3, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceArray;

    iget-object v4, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    move-object v3, p3

    move-object v5, p1

    move v7, p2

    move-object v8, p0

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceArray;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    return-object p3

    .line 44
    :pswitch_1
    new-instance p3, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceInt;

    iget-object v4, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    move-object v3, p3

    move-object v5, p1

    move v7, p2

    move-object v8, p0

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceInt;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    return-object p3

    :pswitch_2
    if-eqz p5, :cond_1

    const/4 v1, 0x1

    .line 40
    aput-boolean v1, p5, v0

    :cond_1
    move-object v3, p0

    move-object v4, p1

    move-object v5, v6

    move v6, p2

    move-object v7, p3

    move-object v8, p4

    .line 42
    invoke-virtual/range {v3 .. v8}, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->findResource(Ljava/lang/String;Ljava/lang/String;ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p1

    return-object p1

    .line 53
    :pswitch_3
    new-instance p3, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;

    iget-object v4, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    move-object v3, p3

    move-object v5, p1

    move v7, p2

    move-object v8, p0

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    return-object p3

    .line 37
    :pswitch_4
    new-instance p3, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceBinary;

    iget-object v4, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    move-object v3, p3

    move-object v5, p1

    move v7, p2

    move-object v8, p0

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceBinary;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    return-object p3

    .line 35
    :pswitch_5
    new-instance p3, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceString;

    iget-object v4, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    move-object v3, p3

    move-object v5, p1

    move v7, p2

    move-object v8, p0

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceString;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    return-object p3

    .line 46
    :cond_2
    new-instance p3, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceIntVector;

    iget-object v4, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    move-object v3, p3

    move-object v5, p1

    move v7, p2

    move-object v8, p0

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceIntVector;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    return-object p3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_5
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
