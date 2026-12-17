.class final Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;
.super Ljava/lang/Object;
.source "RuleBasedCollator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/RuleBasedCollator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UCAConstants"
.end annotation


# instance fields
.field FIRST_IMPLICIT_:[I

.field FIRST_NON_VARIABLE_:[I

.field FIRST_PRIMARY_IGNORABLE_:[I

.field FIRST_SECONDARY_IGNORABLE_:[I

.field FIRST_TERTIARY_IGNORABLE_:[I

.field FIRST_TRAILING_:[I

.field FIRST_VARIABLE_:[I

.field LAST_IMPLICIT_:[I

.field LAST_NON_VARIABLE_:[I

.field LAST_PRIMARY_IGNORABLE_:[I

.field LAST_SECONDARY_IGNORABLE_:[I

.field LAST_TERTIARY_IGNORABLE_:[I

.field LAST_TRAILING_:[I

.field LAST_VARIABLE_:[I

.field PRIMARY_IMPLICIT_MAX_:I

.field PRIMARY_IMPLICIT_MIN_:I

.field PRIMARY_SPECIAL_MAX_:I

.field PRIMARY_SPECIAL_MIN_:I

.field PRIMARY_TOP_MIN_:I

.field PRIMARY_TRAILING_MAX_:I

.field PRIMARY_TRAILING_MIN_:I

.field RESET_TOP_VALUE_:[I


# direct methods
.method constructor <init>()V
    .locals 2

    .line 1620
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 1621
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TERTIARY_IGNORABLE_:[I

    new-array v1, v0, [I

    .line 1622
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TERTIARY_IGNORABLE_:[I

    new-array v1, v0, [I

    .line 1623
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_PRIMARY_IGNORABLE_:[I

    new-array v1, v0, [I

    .line 1624
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_SECONDARY_IGNORABLE_:[I

    new-array v1, v0, [I

    .line 1625
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_SECONDARY_IGNORABLE_:[I

    new-array v1, v0, [I

    .line 1626
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_PRIMARY_IGNORABLE_:[I

    new-array v1, v0, [I

    .line 1627
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_VARIABLE_:[I

    new-array v1, v0, [I

    .line 1628
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_VARIABLE_:[I

    new-array v1, v0, [I

    .line 1629
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_NON_VARIABLE_:[I

    new-array v1, v0, [I

    .line 1630
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_NON_VARIABLE_:[I

    new-array v1, v0, [I

    .line 1631
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->RESET_TOP_VALUE_:[I

    new-array v1, v0, [I

    .line 1632
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_IMPLICIT_:[I

    new-array v1, v0, [I

    .line 1633
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_IMPLICIT_:[I

    new-array v1, v0, [I

    .line 1634
    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TRAILING_:[I

    new-array v0, v0, [I

    .line 1635
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TRAILING_:[I

    return-void
.end method
