.class Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;
.super Ljava/lang/Object;
.source "PluralRules.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ibm/icu/text/PluralRules$RangeConstraint;->toString()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ListBuilder"
.end annotation


# instance fields
.field sb:Ljava/lang/StringBuilder;

.field final synthetic this$0:Lcom/ibm/icu/text/PluralRules$RangeConstraint;


# direct methods
.method constructor <init>(Lcom/ibm/icu/text/PluralRules$RangeConstraint;)V
    .locals 1

    .line 558
    iput-object p1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->this$0:Lcom/ibm/icu/text/PluralRules$RangeConstraint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 559
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "["

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->sb:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method add(Ljava/lang/String;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 561
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;

    move-result-object p1

    return-object p1
.end method

.method add(Ljava/lang/String;Ljava/lang/Object;)Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;
    .locals 2

    .line 564
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 565
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->sb:Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 567
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1

    .line 569
    iget-object p1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->sb:Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 574
    iget-object v0, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->sb:Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 575
    iput-object v1, p0, Lcom/ibm/icu/text/PluralRules$RangeConstraint$1ListBuilder;->sb:Ljava/lang/StringBuilder;

    return-object v0
.end method
