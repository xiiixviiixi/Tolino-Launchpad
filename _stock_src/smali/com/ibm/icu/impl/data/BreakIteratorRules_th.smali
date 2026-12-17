.class public Lcom/ibm/icu/impl/data/BreakIteratorRules_th;
.super Ljava/util/ListResourceBundle;
.source "BreakIteratorRules_th.java"


# static fields
.field private static final DATA_NAME:Ljava/lang/String; = "data/th.brk"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/util/ListResourceBundle;-><init>()V

    return-void
.end method


# virtual methods
.method public getContents()[[Ljava/lang/Object;
    .locals 7

    const-string v0, "data/th.brk"

    .line 17
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUData;->exists(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_0

    new-array v0, v2, [I

    .line 22
    fill-array-data v0, :array_0

    const-class v1, Ljava/lang/Object;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/Object;

    return-object v0

    :cond_0
    const/4 v1, 0x3

    new-array v1, v1, [[Ljava/lang/Object;

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "BreakIteratorClasses"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "RuleBasedBreakIterator"

    const-string v6, "DictionaryBasedBreakIterator"

    .line 25
    filled-new-array {v4, v6, v6, v4}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    aput-object v3, v1, v5

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "WordBreakDictionary"

    aput-object v4, v3, v5

    aput-object v0, v3, v6

    aput-object v3, v1, v6

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "LineBreakDictionary"

    aput-object v4, v3, v5

    aput-object v0, v3, v6

    aput-object v3, v1, v2

    return-object v1

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method
