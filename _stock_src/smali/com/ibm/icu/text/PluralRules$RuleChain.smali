.class Lcom/ibm/icu/text/PluralRules$RuleChain;
.super Ljava/lang/Object;
.source "PluralRules.java"

# interfaces
.implements Lcom/ibm/icu/text/PluralRules$RuleList;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/PluralRules;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RuleChain"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final next:Lcom/ibm/icu/text/PluralRules$RuleChain;

.field private final rule:Lcom/ibm/icu/text/PluralRules$Rule;


# direct methods
.method public constructor <init>(Lcom/ibm/icu/text/PluralRules$Rule;)V
    .locals 1

    const/4 v0, 0x0

    .line 718
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/PluralRules$RuleChain;-><init>(Lcom/ibm/icu/text/PluralRules$Rule;Lcom/ibm/icu/text/PluralRules$RuleChain;)V

    return-void
.end method

.method private constructor <init>(Lcom/ibm/icu/text/PluralRules$Rule;Lcom/ibm/icu/text/PluralRules$RuleChain;)V
    .locals 0

    .line 721
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 722
    iput-object p1, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    .line 723
    iput-object p2, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->next:Lcom/ibm/icu/text/PluralRules$RuleChain;

    return-void
.end method

.method private selectRule(D)Lcom/ibm/icu/text/PluralRules$Rule;
    .locals 2

    .line 732
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->next:Lcom/ibm/icu/text/PluralRules$RuleChain;

    if-eqz v0, :cond_0

    .line 733
    invoke-direct {v0, p1, p2}, Lcom/ibm/icu/text/PluralRules$RuleChain;->selectRule(D)Lcom/ibm/icu/text/PluralRules$Rule;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 735
    iget-object v1, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    invoke-interface {v1, p1, p2}, Lcom/ibm/icu/text/PluralRules$Rule;->appliesTo(D)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 736
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    :cond_1
    return-object v0
.end method


# virtual methods
.method public addRule(Lcom/ibm/icu/text/PluralRules$Rule;)Lcom/ibm/icu/text/PluralRules$RuleChain;
    .locals 1

    .line 727
    new-instance v0, Lcom/ibm/icu/text/PluralRules$RuleChain;

    invoke-direct {v0, p1, p0}, Lcom/ibm/icu/text/PluralRules$RuleChain;-><init>(Lcom/ibm/icu/text/PluralRules$Rule;Lcom/ibm/icu/text/PluralRules$RuleChain;)V

    return-object v0
.end method

.method public getKeywords()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 750
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-string v1, "other"

    .line 751
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object v1, p0

    :goto_0
    if-eqz v1, :cond_0

    .line 754
    iget-object v2, v1, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    invoke-interface {v2}, Lcom/ibm/icu/text/PluralRules$Rule;->getKeyword()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 755
    iget-object v1, v1, Lcom/ibm/icu/text/PluralRules$RuleChain;->next:Lcom/ibm/icu/text/PluralRules$RuleChain;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getRepeatLimit()I
    .locals 3

    const/4 v0, 0x0

    move-object v1, p0

    :goto_0
    if-eqz v1, :cond_0

    .line 781
    iget-object v2, v1, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    invoke-interface {v2, v0}, Lcom/ibm/icu/text/PluralRules$Rule;->updateRepeatLimit(I)I

    move-result v0

    .line 782
    iget-object v1, v1, Lcom/ibm/icu/text/PluralRules$RuleChain;->next:Lcom/ibm/icu/text/PluralRules$RuleChain;

    goto :goto_0

    :cond_0
    return v0
.end method

.method public isLimited(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    :goto_0
    if-eqz v1, :cond_2

    .line 766
    iget-object v3, v1, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    invoke-interface {v3}, Lcom/ibm/icu/text/PluralRules$Rule;->getKeyword()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 767
    iget-object v2, v1, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    invoke-interface {v2}, Lcom/ibm/icu/text/PluralRules$Rule;->isLimited()Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    const/4 v2, 0x1

    .line 772
    :cond_1
    iget-object v1, v1, Lcom/ibm/icu/text/PluralRules$RuleChain;->next:Lcom/ibm/icu/text/PluralRules$RuleChain;

    goto :goto_0

    :cond_2
    return v2
.end method

.method public select(D)Ljava/lang/String;
    .locals 0

    .line 742
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/PluralRules$RuleChain;->selectRule(D)Lcom/ibm/icu/text/PluralRules$Rule;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "other"

    return-object p1

    .line 746
    :cond_0
    invoke-interface {p1}, Lcom/ibm/icu/text/PluralRules$Rule;->getKeyword()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 788
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->rule:Lcom/ibm/icu/text/PluralRules$Rule;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 789
    iget-object v1, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->next:Lcom/ibm/icu/text/PluralRules$RuleChain;

    if-eqz v1, :cond_0

    .line 790
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ibm/icu/text/PluralRules$RuleChain;->next:Lcom/ibm/icu/text/PluralRules$RuleChain;

    invoke-virtual {v2}, Lcom/ibm/icu/text/PluralRules$RuleChain;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method
