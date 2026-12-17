.class Lcom/ibm/icu/text/PluralRules$AndConstraint;
.super Lcom/ibm/icu/text/PluralRules$BinaryConstraint;
.source "PluralRules.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/PluralRules;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AndConstraint"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x6bc9ed26013a36e3L


# direct methods
.method constructor <init>(Lcom/ibm/icu/text/PluralRules$Constraint;Lcom/ibm/icu/text/PluralRules$Constraint;)V
    .locals 1

    const-string v0, " && "

    .line 631
    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/PluralRules$BinaryConstraint;-><init>(Lcom/ibm/icu/text/PluralRules$Constraint;Lcom/ibm/icu/text/PluralRules$Constraint;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public isFulfilled(D)Z
    .locals 1

    .line 635
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$AndConstraint;->a:Lcom/ibm/icu/text/PluralRules$Constraint;

    invoke-interface {v0, p1, p2}, Lcom/ibm/icu/text/PluralRules$Constraint;->isFulfilled(D)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$AndConstraint;->b:Lcom/ibm/icu/text/PluralRules$Constraint;

    invoke-interface {v0, p1, p2}, Lcom/ibm/icu/text/PluralRules$Constraint;->isFulfilled(D)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isLimited()Z
    .locals 1

    .line 641
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$AndConstraint;->a:Lcom/ibm/icu/text/PluralRules$Constraint;

    invoke-interface {v0}, Lcom/ibm/icu/text/PluralRules$Constraint;->isLimited()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$AndConstraint;->b:Lcom/ibm/icu/text/PluralRules$Constraint;

    invoke-interface {v0}, Lcom/ibm/icu/text/PluralRules$Constraint;->isLimited()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
