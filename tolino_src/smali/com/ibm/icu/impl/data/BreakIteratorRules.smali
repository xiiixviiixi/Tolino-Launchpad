.class public Lcom/ibm/icu/impl/data/BreakIteratorRules;
.super Ljava/util/ListResourceBundle;
.source "BreakIteratorRules.java"


# static fields
.field static final contents:[[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [[Ljava/lang/Object;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "BreakIteratorClasses"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "RuleBasedBreakIterator"

    .line 24
    filled-new-array {v3, v3, v3, v3, v3}, [Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    aput-object v2, v1, v4

    sput-object v1, Lcom/ibm/icu/impl/data/BreakIteratorRules;->contents:[[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/util/ListResourceBundle;-><init>()V

    return-void
.end method


# virtual methods
.method public getContents()[[Ljava/lang/Object;
    .locals 1

    .line 21
    sget-object v0, Lcom/ibm/icu/impl/data/BreakIteratorRules;->contents:[[Ljava/lang/Object;

    return-object v0
.end method
