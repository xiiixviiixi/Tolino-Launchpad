.class Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;
.super Ljava/lang/Object;
.source "RuleBasedCollator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/RuleBasedCollator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "shiftValues"
.end annotation


# instance fields
.field primShift:I

.field secShift:I

.field terShift:I

.field final synthetic this$0:Lcom/ibm/icu/text/RuleBasedCollator;


# direct methods
.method private constructor <init>(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 0

    .line 4224
    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->this$0:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x18

    .line 4225
    iput p1, p0, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    .line 4226
    iput p1, p0, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    .line 4227
    iput p1, p0, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$1;)V
    .locals 0

    .line 4224
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;)V

    return-void
.end method
