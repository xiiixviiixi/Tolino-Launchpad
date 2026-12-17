.class final Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;
.super Ljava/lang/Object;
.source "DecimalFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/DecimalFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AffixForCurrency"
.end annotation


# instance fields
.field private negPrefixPatternForCurrency:Ljava/lang/String;

.field private negSuffixPatternForCurrency:Ljava/lang/String;

.field private patternType:I

.field private posPrefixPatternForCurrency:Ljava/lang/String;

.field private posSuffixPatternForCurrency:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 5517
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5507
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->negPrefixPatternForCurrency:Ljava/lang/String;

    .line 5509
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->negSuffixPatternForCurrency:Ljava/lang/String;

    .line 5511
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->posPrefixPatternForCurrency:Ljava/lang/String;

    .line 5513
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->posSuffixPatternForCurrency:Ljava/lang/String;

    .line 5518
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->negPrefixPatternForCurrency:Ljava/lang/String;

    .line 5519
    iput-object p2, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->negSuffixPatternForCurrency:Ljava/lang/String;

    .line 5520
    iput-object p3, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->posPrefixPatternForCurrency:Ljava/lang/String;

    .line 5521
    iput-object p4, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->posSuffixPatternForCurrency:Ljava/lang/String;

    .line 5522
    iput p5, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->patternType:I

    return-void
.end method


# virtual methods
.method public getNegPrefix()Ljava/lang/String;
    .locals 1

    .line 5526
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->negPrefixPatternForCurrency:Ljava/lang/String;

    return-object v0
.end method

.method public getNegSuffix()Ljava/lang/String;
    .locals 1

    .line 5530
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->negSuffixPatternForCurrency:Ljava/lang/String;

    return-object v0
.end method

.method public getPatternType()I
    .locals 1

    .line 5542
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->patternType:I

    return v0
.end method

.method public getPosPrefix()Ljava/lang/String;
    .locals 1

    .line 5534
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->posPrefixPatternForCurrency:Ljava/lang/String;

    return-object v0
.end method

.method public getPosSuffix()Ljava/lang/String;
    .locals 1

    .line 5538
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->posSuffixPatternForCurrency:Ljava/lang/String;

    return-object v0
.end method
