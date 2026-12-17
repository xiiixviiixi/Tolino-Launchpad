.class Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;
.super Ljava/lang/Object;
.source "RuleBasedCollator.java"

# interfaces
.implements Lcom/ibm/icu/impl/Trie$DataManipulate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/RuleBasedCollator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DataManipulate"
.end annotation


# static fields
.field private static m_instance_:Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1613
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getInstance()Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;
    .locals 1

    .line 1595
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;->m_instance_:Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;

    if-nez v0, :cond_0

    .line 1596
    new-instance v0, Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;

    invoke-direct {v0}, Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;-><init>()V

    sput-object v0, Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;->m_instance_:Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;

    .line 1598
    :cond_0
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;->m_instance_:Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;

    return-object v0
.end method


# virtual methods
.method public final getFoldingOffset(I)I
    .locals 2

    .line 1585
    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const v0, 0xffffff

    and-int/2addr p1, v0

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
