.class final Lcom/ibm/icu/text/CollationRuleParser;
.super Ljava/lang/Object;
.source "CollationRuleParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/CollationRuleParser$TokenOption;,
        Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;,
        Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;,
        Lcom/ibm/icu/text/CollationRuleParser$Token;,
        Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;,
        Lcom/ibm/icu/text/CollationRuleParser$OptionSet;
    }
.end annotation


# static fields
.field private static final INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

.field private static final RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

.field static final ReorderingTokensArray:[Ljava/lang/String;

.field private static final TOKEN_BEFORE_:I = 0x3

.field private static final TOKEN_POLARITY_POSITIVE_:I = 0x1

.field static final TOKEN_RESET_:I = -0x21524111

.field private static final TOKEN_SUCCESS_MASK_:I = 0x10

.field private static final TOKEN_TOP_MASK_:I = 0x4

.field private static final TOKEN_UNSET_:I = -0x1

.field private static final TOKEN_VARIABLE_TOP_MASK_:I = 0x8


# instance fields
.field private m_UCAColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

.field m_copySet_:Lcom/ibm/icu/text/UnicodeSet;

.field private m_currentRangeCp_:I

.field private m_currentStarredCharIndex_:I

.field private m_current_:I

.field private m_extraCurrent_:I

.field m_hashTable_:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ibm/icu/text/CollationRuleParser$Token;",
            "Lcom/ibm/icu/text/CollationRuleParser$Token;",
            ">;"
        }
    .end annotation
.end field

.field private m_inRange_:Z

.field private m_isStarred_:Z

.field private m_lastRangeCp_:I

.field private m_lastStarredCharIndex_:I

.field m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

.field private m_optionEnd_:I

.field private m_optionarg_:I

.field m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

.field private m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

.field private m_previousCp_:I

.field m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

.field m_resultLength_:I

.field private m_rules_:Ljava/lang/String;

.field private m_savedIsStarred_:Z

.field m_source_:Ljava/lang/StringBuilder;

.field private m_utilCEBuffer_:[I

.field private m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

.field m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;


# direct methods
.method static constructor <clinit>()V
    .locals 23

    const/16 v0, 0xf

    new-array v1, v0, [Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    .line 520
    sput-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    .line 522
    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_NON_VARIABLE_:[I

    sget-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v4, v4, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_IMPLICIT_:[I

    invoke-direct {v2, v3, v4}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 526
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v4, v4, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_PRIMARY_IGNORABLE_:[I

    const/4 v5, 0x0

    invoke-direct {v2, v4, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 530
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v6, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v6, v6, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_PRIMARY_IGNORABLE_:[I

    invoke-direct {v2, v6, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v6, 0x2

    aput-object v2, v1, v6

    .line 535
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v7, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v7, v7, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_SECONDARY_IGNORABLE_:[I

    invoke-direct {v2, v7, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v7, 0x3

    aput-object v2, v1, v7

    .line 539
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v8, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v8, v8, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_SECONDARY_IGNORABLE_:[I

    invoke-direct {v2, v8, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v8, 0x4

    aput-object v2, v1, v8

    .line 543
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v9, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v9, v9, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TERTIARY_IGNORABLE_:[I

    invoke-direct {v2, v9, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v9, 0x5

    aput-object v2, v1, v9

    .line 547
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v10, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v10, v10, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TERTIARY_IGNORABLE_:[I

    invoke-direct {v2, v10, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v10, 0x6

    aput-object v2, v1, v10

    .line 551
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v11, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v11, v11, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_VARIABLE_:[I

    invoke-direct {v2, v11, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/4 v11, 0x7

    aput-object v2, v1, v11

    .line 555
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v12, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v12, v12, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_VARIABLE_:[I

    invoke-direct {v2, v12, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/16 v12, 0x8

    aput-object v2, v1, v12

    .line 559
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v13, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v13, v13, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_NON_VARIABLE_:[I

    invoke-direct {v2, v13, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/16 v13, 0x9

    aput-object v2, v1, v13

    .line 563
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v14, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v14, v14, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_NON_VARIABLE_:[I

    sget-object v15, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v15, v15, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_IMPLICIT_:[I

    invoke-direct {v2, v14, v15}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/16 v14, 0xa

    aput-object v2, v1, v14

    .line 567
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v15, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v15, v15, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_IMPLICIT_:[I

    invoke-direct {v2, v15, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/16 v15, 0xb

    aput-object v2, v1, v15

    .line 571
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v0, v0, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_IMPLICIT_:[I

    sget-object v15, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v15, v15, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TRAILING_:[I

    invoke-direct {v2, v0, v15}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/16 v0, 0xc

    aput-object v2, v1, v0

    .line 575
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v15, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v15, v15, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->FIRST_TRAILING_:[I

    invoke-direct {v2, v15, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/16 v15, 0xd

    aput-object v2, v1, v15

    .line 579
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    new-instance v2, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    sget-object v15, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget-object v15, v15, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->LAST_TRAILING_:[I

    invoke-direct {v2, v15, v5}, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;-><init>([I[I)V

    const/16 v15, 0xe

    aput-object v2, v1, v15

    .line 582
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    aget-object v1, v1, v15

    sget-object v2, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget v2, v2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_SPECIAL_MIN_:I

    shl-int/lit8 v2, v2, 0x18

    iput v2, v1, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_limitCE_:I

    const/16 v1, 0x14

    new-array v1, v1, [Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    .line 585
    sput-object v1, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v2, "non-ignorable"

    const-string/jumbo v15, "shifted"

    .line 586
    filled-new-array {v2, v15}, [Ljava/lang/String;

    move-result-object v2

    new-array v15, v6, [I

    .line 587
    fill-array-data v15, :array_0

    .line 589
    new-instance v0, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v14, "alternate"

    invoke-direct {v0, v14, v4, v2, v15}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v0, v1, v3

    const-string v0, "2"

    .line 593
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [I

    const/16 v14, 0x11

    aput v14, v2, v3

    .line 596
    sget-object v15, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v14, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v13, "backwards"

    invoke-direct {v14, v13, v3, v1, v2}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v14, v15, v4

    const-string v1, "off"

    const-string v2, "on"

    .line 601
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v2

    new-array v4, v6, [I

    .line 602
    fill-array-data v4, :array_1

    .line 605
    sget-object v13, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v14, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v15, "caseLevel"

    invoke-direct {v14, v15, v7, v2, v4}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v14, v13, v6

    const-string v13, "lower"

    const-string/jumbo v14, "upper"

    .line 611
    filled-new-array {v13, v14, v1}, [Ljava/lang/String;

    move-result-object v1

    new-array v13, v7, [I

    .line 612
    fill-array-data v13, :array_2

    .line 616
    sget-object v14, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v15, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v3, "caseFirst"

    invoke-direct {v15, v3, v6, v1, v13}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v15, v14, v7

    .line 619
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v3, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v6, "normalization"

    invoke-direct {v3, v6, v8, v2, v4}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v3, v1, v8

    .line 622
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v3, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v6, "hiraganaQ"

    invoke-direct {v3, v6, v10, v2, v4}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v3, v1, v9

    const-string v1, "1"

    const-string v2, "3"

    const-string v3, "4"

    const-string v4, "I"

    .line 630
    filled-new-array {v1, v0, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    new-array v4, v9, [I

    .line 631
    fill-array-data v4, :array_3

    .line 637
    sget-object v6, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v8, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string/jumbo v13, "strength"

    invoke-direct {v8, v13, v9, v3, v4}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v8, v6, v10

    .line 640
    sget-object v3, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v4, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string/jumbo v6, "variable top"

    invoke-direct {v4, v6, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v4, v3, v11

    .line 643
    sget-object v3, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v4, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v6, "rearrange"

    invoke-direct {v4, v6, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    aput-object v4, v3, v12

    .line 649
    filled-new-array {v1, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    new-array v1, v7, [I

    .line 650
    fill-array-data v1, :array_4

    .line 654
    sget-object v2, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v3, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v4, "before"

    invoke-direct {v3, v4, v11, v0, v1}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v0, 0x9

    aput-object v3, v2, v0

    .line 657
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string/jumbo v2, "top"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    const-string v16, "primary"

    const-string v17, "secondary"

    const-string/jumbo v18, "tertiary"

    const-string/jumbo v19, "variable"

    const-string v20, "regular"

    const-string v21, "implicit"

    const-string/jumbo v22, "trailing"

    .line 667
    filled-new-array/range {v16 .. v22}, [Ljava/lang/String;

    move-result-object v0

    new-array v1, v11, [I

    const/4 v2, 0x0

    .line 670
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 672
    sget-object v2, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v3, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v4, "first"

    invoke-direct {v3, v4, v11, v0, v1}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v4, 0xb

    aput-object v3, v2, v4

    .line 675
    sget-object v2, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v3, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v4, "last"

    invoke-direct {v3, v4, v11, v0, v1}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v0, 0xc

    aput-object v3, v2, v0

    .line 678
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v2, "optimize"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 681
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string/jumbo v2, "suppressContractions"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 684
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string/jumbo v2, "undefined"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 687
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v2, "reorder"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    .line 690
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v2, "charsetname"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    .line 693
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v2, "charset"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    .line 696
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    const-string v2, "import"

    invoke-direct {v1, v2, v11, v5, v5}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;-><init>(Ljava/lang/String;I[Ljava/lang/String;[I)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    const-string v0, "SPACE"

    const-string v1, "PUNCT"

    const-string v2, "SYMBOL"

    const-string v3, "CURRENCY"

    const-string v4, "DIGIT"

    .line 2316
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/CollationRuleParser;->ReorderingTokensArray:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x15
        0x14
    .end array-data

    :array_1
    .array-data 4
        0x10
        0x11
    .end array-data

    :array_2
    .array-data 4
        0x18
        0x19
        0x10
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0xf
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 704
    new-instance v0, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 705
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationElementIterator(Ljava/lang/String;)Lcom/ibm/icu/text/CollationElementIterator;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_UCAColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 707
    iput-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    const/4 v0, 0x0

    .line 2056
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    .line 48
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationRuleParser;->preprocessRules(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1, v0}, Lcom/ibm/icu/text/Normalizer;->decompose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    .line 53
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    .line 56
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 59
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    const/4 p1, 0x0

    .line 61
    iput-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 62
    new-instance p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    invoke-direct {p1}, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;-><init>()V

    iput-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    .line 63
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_hashTable_:Ljava/util/Map;

    .line 64
    new-instance p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p1, v1}, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;)V

    iput-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    const/16 p1, 0x200

    new-array p1, p1, [Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    .line 65
    iput-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    .line 66
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    return-void
.end method

.method private doEndParseNextToken(IZIIZI)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return v0

    .line 1751
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    .line 1752
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v0, v1}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    .line 1755
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput p1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_strength_:I

    .line 1758
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput p3, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionOffset_:I

    .line 1759
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput p4, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionLen_:I

    .line 1760
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    const/4 p3, 0x0

    if-eqz p5, :cond_2

    const/16 p4, 0x8

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    :goto_0
    if-eqz p2, :cond_3

    const/4 p3, 0x4

    :cond_3
    or-int p2, p4, p3

    or-int/2addr p2, p6

    int-to-char p2, p2

    iput-char p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_flags_:C

    .line 1763
    iget p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    return p1
.end method

.method private final doSetTop()Z
    .locals 4

    .line 1171
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1172
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    const v1, 0xfffe

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1173
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v1, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    aget-object v0, v0, v1

    .line 1175
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startCE_:I

    shr-int/lit8 v2, v2, 0x10

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1176
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startCE_:I

    const v2, 0xffff

    and-int/2addr v0, v2

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1177
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    const/4 v1, 0x3

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1178
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v3, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    aget-object v0, v0, v3

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startContCE_:I

    if-nez v0, :cond_0

    .line 1180
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    goto :goto_0

    .line 1183
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v3, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    aget-object v1, v1, v3

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startContCE_:I

    shr-int/lit8 v1, v1, 0x10

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1186
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v3, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    aget-object v1, v1, v3

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startContCE_:I

    and-int/2addr v1, v2

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1189
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1190
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    const/4 v1, 0x5

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private getVirginBefore(Lcom/ibm/icu/text/CollationRuleParser$Token;I)Lcom/ibm/icu/text/CollationRuleParser$Token;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 1778
    iget p1, p1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    const v1, 0xffffff

    and-int/2addr p1, v1

    .line 1779
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_UCAColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, p1, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    goto :goto_0

    .line 1782
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_UCAColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v2, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v3, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    add-int/2addr v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 1787
    :goto_0
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_UCAColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {p1}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p1

    and-int/lit16 p1, p1, -0xc1

    .line 1788
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_UCAColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    :cond_1
    ushr-int/lit8 v4, p1, 0x18

    .line 1796
    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget v5, v5, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MIN_:I

    if-lt v4, v5, :cond_3

    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget v5, v5, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MAX_:I

    if-gt v4, v5, :cond_3

    const/high16 p2, -0x10000

    and-int/2addr p1, p2

    and-int/2addr v1, p2

    shr-int/lit8 v1, v1, 0x10

    or-int/2addr p1, v1

    .line 1800
    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    invoke-virtual {v1, p1}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getRawFromImplicit(I)I

    move-result p1

    .line 1801
    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getCodePointFromRaw(I)I

    move-result v1

    .line 1802
    sget-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    invoke-virtual {v4, p1}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getImplicitFromRaw(I)I

    move-result p1

    .line 1803
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    and-int v5, p1, p2

    or-int/lit16 v5, v5, 0x505

    aput v5, v4, v3

    shl-int/lit8 p1, p1, 0x10

    and-int/2addr p1, p2

    or-int/lit16 p1, p1, 0xc0

    .line 1804
    aput p1, v4, v0

    .line 1806
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1807
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    const p2, 0xfffe

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1808
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    int-to-char p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1809
    iget p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    add-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1810
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr p2, v0

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    .line 1812
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p2, p2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    shl-int/lit8 p2, p2, 0x18

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    or-int/2addr p2, v1

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 1814
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iput-object p2, p1, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    .line 1815
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_hashTable_:Ljava/util/Map;

    iget-object p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-nez p1, :cond_8

    .line 1818
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    invoke-direct {v1}, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;-><init>()V

    aput-object v1, p1, p2

    .line 1819
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iget-object p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    aget p2, p2, v3

    and-int/lit16 p2, p2, -0xc1

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 1821
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    aget p1, p1, v0

    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1822
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iget-object p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    aget p2, p2, v0

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    goto :goto_1

    .line 1826
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 1828
    :goto_1
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    .line 1829
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextContCE_:I

    .line 1830
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousCE_:I

    .line 1831
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousContCE_:I

    .line 1832
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput-boolean v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_indirect_:Z

    .line 1834
    new-instance p1, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {p1}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    .line 1835
    invoke-direct {p0, v2, p1}, Lcom/ibm/icu/text/CollationRuleParser;->initAReset(ILcom/ibm/icu/text/CollationRuleParser$Token;)I

    goto/16 :goto_5

    .line 1841
    :cond_3
    sget-object v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->INVERSE_UCA_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    invoke-virtual {v4, p1, v1, p2, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->getInversePrevCE(III[I)I

    .line 1848
    sget-object v4, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->INVERSE_UCA_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    aget v6, v5, v3

    aget v5, v5, v0

    invoke-virtual {v4, p1, v1, v6, v5}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->getCEStrengthDifference(IIII)I

    move-result v4

    if-ge v4, p2, :cond_6

    if-ne p2, v0, :cond_4

    .line 1853
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    add-int/lit16 p1, p1, -0x200

    aput p1, v4, v3

    goto :goto_2

    .line 1855
    :cond_4
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    add-int/lit8 p1, p1, -0x2

    aput p1, v4, v3

    .line 1857
    :goto_2
    invoke-static {v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result p1

    if-eqz p1, :cond_6

    if-ne p2, v0, :cond_5

    .line 1859
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    add-int/lit16 v1, v1, -0x200

    aput v1, p1, v0

    goto :goto_3

    .line 1861
    :cond_5
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    add-int/lit8 v1, v1, -0x2

    aput v1, p1, v0

    .line 1914
    :cond_6
    :goto_3
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    add-int/lit8 p2, p2, -0xa

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1915
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/lit8 p2, p2, 0xa

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    .line 1916
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    invoke-direct {v1}, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;-><init>()V

    aput-object v1, p1, p2

    .line 1917
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iget-object p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    aget p2, p2, v3

    and-int/lit16 p2, p2, -0xc1

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 1919
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    aget p1, p1, v0

    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1920
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iget-object p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilCEBuffer_:[I

    aget p2, p2, v0

    iput p2, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    goto :goto_4

    .line 1924
    :cond_7
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 1926
    :goto_4
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    .line 1927
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextContCE_:I

    .line 1928
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousCE_:I

    .line 1929
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousContCE_:I

    .line 1930
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object p1, p1, p2

    iput-boolean v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_indirect_:Z

    .line 1931
    new-instance p1, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {p1}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    .line 1932
    invoke-direct {p0, v2, p1}, Lcom/ibm/icu/text/CollationRuleParser;->initAReset(ILcom/ibm/icu/text/CollationRuleParser$Token;)I

    :cond_8
    :goto_5
    return-object p1
.end method

.method private initAReset(ILcom/ibm/icu/text/CollationRuleParser$Token;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1952
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    array-length v2, v1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    if-ne v0, v2, :cond_0

    shl-int/lit8 v2, v0, 0x1

    .line 1955
    new-array v2, v2, [Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    add-int/2addr v0, v3

    .line 1956
    invoke-static {v1, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1957
    iput-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    .line 1960
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iput-object v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    .line 1961
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    shl-int/lit8 v0, v0, 0x18

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    or-int/2addr v0, v1

    iput v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 1963
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionLen_:I

    shl-int/lit8 v0, v0, 0x18

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionOffset_:I

    or-int/2addr v0, v1

    iput v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    .line 1966
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_flags_:C

    iput-char v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_flags_:C

    .line 1968
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixOffset_:I

    if-eqz v0, :cond_1

    .line 1969
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    .line 1972
    :cond_1
    iput v4, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    .line 1974
    iput v3, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_polarity_:I

    const v0, -0x21524111

    .line 1975
    iput v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    const/4 v0, 0x0

    .line 1976
    iput-object v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1977
    iput-object v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1978
    iput v4, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    .line 1979
    iput v4, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    .line 1980
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v1, v1, v2

    iput-object v1, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    .line 1981
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v1, v1, v2

    iput-object v0, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1982
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v1, v1, v2

    iput-object v0, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1983
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v1, v1, v2

    iput-object v0, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1984
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v1, v1, v2

    iput-object v0, v1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1985
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v0, v0, v1

    iput-object p2, v0, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_reset_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-lez p1, :cond_2

    .line 1999
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-le v0, v3, :cond_2

    .line 2000
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    sub-int v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    or-int/2addr v0, v1

    iput v0, p2, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 2004
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    add-int/2addr v0, v1

    sub-int/2addr v0, p1

    shl-int/lit8 v0, v0, 0x18

    or-int v4, v0, p1

    .line 2010
    :cond_2
    iget p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    .line 2011
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_hashTable_:Ljava/util/Map;

    invoke-interface {p1, p2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v4
.end method

.method private initializeParsedToken()V
    .locals 2

    .line 1730
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    const/4 v1, 0x0

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    .line 1731
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1732
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixOffset_:I

    .line 1733
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixLen_:I

    .line 1734
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput-char v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    return-void
.end method

.method private static isCharNewLine(C)Z
    .locals 1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0x85

    if-eq p0, v0, :cond_0

    const/16 v0, 0xc

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2028

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2029

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static final isSpecialChar(C)Z
    .locals 1

    const/16 v0, 0x2f

    if-gt p0, v0, :cond_0

    const/16 v0, 0x20

    if-ge p0, v0, :cond_4

    :cond_0
    const/16 v0, 0x3f

    if-gt p0, v0, :cond_1

    const/16 v0, 0x3a

    if-ge p0, v0, :cond_4

    :cond_1
    const/16 v0, 0x60

    if-gt p0, v0, :cond_2

    const/16 v0, 0x5b

    if-ge p0, v0, :cond_4

    :cond_2
    const/16 v0, 0x7e

    if-gt p0, v0, :cond_3

    const/16 v0, 0x7d

    if-ge p0, v0, :cond_4

    :cond_3
    const/16 v0, 0x7b

    if-ne p0, v0, :cond_5

    :cond_4
    const/4 p0, 0x1

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private parseNextToken(Z)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1233
    iget-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_inRange_:Z

    if-eqz v0, :cond_0

    .line 1235
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationRuleParser;->processNextCodePointInRange()I

    move-result p1

    return p1

    .line 1236
    :cond_0
    iget-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    if-eqz v0, :cond_1

    .line 1238
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationRuleParser;->processNextTokenInTheStarredList()I

    move-result p1

    return p1

    .line 1242
    :cond_1
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/CollationRuleParser;->parseNextTokenInternal(Z)I

    move-result p1

    .line 1245
    iget-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_inRange_:Z

    if-eqz v0, :cond_5

    .line 1248
    iget p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastRangeCp_:I

    if-lez p1, :cond_3

    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_previousCp_:I

    if-eq p1, v0, :cond_2

    goto :goto_0

    .line 1249
    :cond_2
    new-instance p1, Ljava/text/ParseException;

    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const-string v1, "Chained range syntax"

    invoke-direct {p1, v1, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p1

    .line 1254
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->codePointAt(I)I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastRangeCp_:I

    .line 1255
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_previousCp_:I

    if-le p1, v0, :cond_4

    add-int/lit8 v0, v0, 0x1

    .line 1260
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentRangeCp_:I

    .line 1264
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p1, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastRangeCp_:I

    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentStarredCharIndex_:I

    .line 1266
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p1, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastStarredCharIndex_:I

    .line 1268
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationRuleParser;->processNextCodePointInRange()I

    move-result p1

    return p1

    .line 1256
    :cond_4
    new-instance p1, Ljava/text/ParseException;

    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const-string v1, "Invalid range"

    invoke-direct {p1, v1, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p1

    .line 1269
    :cond_5
    iget-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    if-eqz v0, :cond_6

    .line 1273
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p1, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentStarredCharIndex_:I

    .line 1274
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget p1, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastStarredCharIndex_:I

    .line 1276
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationRuleParser;->processNextTokenInTheStarredList()I

    move-result p1

    :cond_6
    return p1
.end method

.method private parseNextTokenInternal(Z)I
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    move-object/from16 v7, p0

    move/from16 v0, p1

    .line 1366
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/CollationRuleParser;->initializeParsedToken()V

    .line 1368
    iget-object v1, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, -0x1

    const/4 v4, 0x1

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    .line 1369
    :goto_0
    iget v14, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    if-ge v14, v1, :cond_3e

    .line 1370
    iget-object v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v14

    const v2, -0x21524111

    const/16 v15, 0x27

    if-eqz v10, :cond_6

    if-ne v14, v15, :cond_0

    const/4 v2, -0x1

    const/4 v10, 0x0

    goto/16 :goto_a

    .line 1376
    :cond_0
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v2, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-eqz v2, :cond_4

    if-eqz v12, :cond_1

    goto :goto_3

    :cond_1
    if-nez v8, :cond_2

    .line 1384
    iget v6, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    :cond_2
    :goto_1
    add-int/lit8 v8, v8, 0x1

    :cond_3
    :goto_2
    const/4 v2, -0x1

    goto/16 :goto_a

    .line 1377
    :cond_4
    :goto_3
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v2, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-nez v2, :cond_5

    .line 1378
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iput v15, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1380
    :cond_5
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v15, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v15, v4

    iput v15, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    goto :goto_2

    :cond_6
    if-eqz v11, :cond_c

    if-ne v5, v3, :cond_7

    .line 1393
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v11, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v2, v11}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    :cond_7
    if-eqz v14, :cond_b

    .line 1395
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    if-eq v2, v1, :cond_b

    if-eqz v12, :cond_9

    .line 1397
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v2, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-nez v2, :cond_8

    .line 1398
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v11, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    iput v11, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1400
    :cond_8
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v11, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v11, v4

    iput v11, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    goto :goto_4

    :cond_9
    if-nez v8, :cond_a

    move v6, v2

    :cond_a
    add-int/lit8 v8, v8, 0x1

    :cond_b
    :goto_4
    const/4 v2, -0x1

    const/4 v11, 0x0

    goto/16 :goto_a

    .line 1411
    :cond_c
    invoke-static {v14}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v15

    if-nez v15, :cond_3

    const/16 v15, 0x21

    if-eq v14, v15, :cond_3

    const/16 v15, 0x23

    if-eq v14, v15, :cond_3b

    const/16 v15, 0x2f

    if-eq v14, v15, :cond_3a

    const/16 v15, 0x40

    if-eq v14, v15, :cond_34

    const/16 v15, 0x7c

    if-eq v14, v15, :cond_33

    const/16 v15, 0x26

    if-eq v14, v15, :cond_31

    const/16 v15, 0x27

    if-eq v14, v15, :cond_29

    const/16 v15, 0x2c

    if-eq v14, v15, :cond_26

    const/16 v15, 0x2d

    if-eq v14, v15, :cond_23

    const/16 v15, 0x5b

    if-eq v14, v15, :cond_1c

    const/16 v2, 0x5c

    if-eq v14, v2, :cond_1b

    const/16 v2, 0x2a

    packed-switch v14, :pswitch_data_0

    if-ne v5, v3, :cond_d

    .line 1688
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v2, v15}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    .line 1690
    :cond_d
    invoke-static {v14}, Lcom/ibm/icu/text/CollationRuleParser;->isSpecialChar(C)Z

    move-result v2

    if-eqz v2, :cond_e

    if-nez v10, :cond_e

    .line 1691
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v2, v15}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    :cond_e
    if-nez v14, :cond_f

    .line 1693
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v2, v4

    if-ne v2, v1, :cond_f

    goto/16 :goto_2

    :cond_f
    if-eqz v12, :cond_11

    .line 1697
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v2, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-nez v2, :cond_10

    .line 1698
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    iput v15, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1700
    :cond_10
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v15, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v15, v4

    iput v15, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    goto/16 :goto_2

    :cond_11
    if-nez v8, :cond_2

    .line 1704
    iget v6, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    goto/16 :goto_1

    :pswitch_0
    if-eq v5, v3, :cond_12

    const/4 v2, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1416
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    :cond_12
    if-ne v0, v4, :cond_13

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move v3, v6

    move v4, v8

    move v5, v9

    .line 1424
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/CollationRuleParser;->resetToTop(ZZIIB)I

    move-result v0

    return v0

    .line 1428
    :cond_13
    iget-object v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v5, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v5, v4

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v2, :cond_14

    .line 1429
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v2, v4

    iput v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 1430
    iput-boolean v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    :cond_14
    const/4 v2, -0x1

    const/16 v5, 0xf

    goto/16 :goto_a

    :pswitch_1
    if-eq v5, v3, :cond_15

    const/4 v2, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1465
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    :cond_15
    if-ne v0, v4, :cond_16

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move v3, v6

    move v4, v8

    move v5, v9

    .line 1473
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/CollationRuleParser;->resetToTop(ZZIIB)I

    move-result v0

    return v0

    .line 1478
    :cond_16
    iget-object v5, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v15, v4

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    const/16 v15, 0x3c

    if-ne v5, v15, :cond_18

    .line 1479
    iget v5, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v5, v4

    iput v5, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 1480
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int/2addr v5, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-ne v3, v15, :cond_17

    .line 1481
    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v3, v4

    iput v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v5, 0x2

    goto :goto_5

    :cond_17
    const/4 v5, 0x1

    goto :goto_5

    :cond_18
    const/4 v5, 0x0

    .line 1491
    :goto_5
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v15, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v15, v4

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-ne v3, v2, :cond_3

    .line 1492
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v2, v4

    iput v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 1493
    iput-boolean v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    goto/16 :goto_2

    :pswitch_2
    const/4 v2, -0x1

    if-eq v5, v2, :cond_19

    const/4 v2, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1450
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    :cond_19
    if-ne v0, v4, :cond_1a

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move v3, v6

    move v4, v8

    move v5, v9

    .line 1458
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/CollationRuleParser;->resetToTop(ZZIIB)I

    move-result v0

    return v0

    :cond_1a
    const/4 v2, -0x1

    const/4 v5, 0x1

    goto/16 :goto_a

    :cond_1b
    const/4 v2, -0x1

    const/4 v11, 0x1

    goto/16 :goto_a

    .line 1509
    :cond_1c
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    const/16 v15, 0x5d

    iget v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-virtual {v3, v15, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    iput v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_optionEnd_:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 1511
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/CollationRuleParser;->readAndSetOption()B

    move-result v3

    .line 1512
    iget v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_optionEnd_:I

    iput v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    and-int/lit8 v15, v3, 0x4

    if-eqz v15, :cond_1f

    if-ne v5, v2, :cond_1e

    .line 1515
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/CollationRuleParser;->doSetTop()Z

    if-eqz v9, :cond_1d

    .line 1520
    iget-object v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1521
    iget-object v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    int-to-char v1, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1522
    iget v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    const/4 v2, 0x2

    add-int/2addr v0, v2

    iput v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1523
    iget-object v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    .line 1525
    :cond_1d
    iget v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v2, 0x1

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1526
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    .line 1533
    :cond_1e
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    goto/16 :goto_2

    :cond_1f
    and-int/lit8 v15, v3, 0x8

    if-eqz v15, :cond_21

    if-eq v5, v2, :cond_20

    const/4 v2, -0x1

    if-eq v5, v2, :cond_20

    const/4 v10, 0x1

    .line 1540
    iget-object v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v1, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1542
    iget-object v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    const v1, 0xffff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1543
    iget v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1544
    iget v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v0, v1

    iput v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 1545
    iget-object v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1546
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    .line 1553
    :cond_20
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v2, v3}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    goto/16 :goto_2

    :cond_21
    and-int/lit8 v3, v3, 0x3

    if-eqz v3, :cond_3

    if-ne v5, v2, :cond_22

    int-to-byte v9, v3

    goto/16 :goto_2

    .line 1561
    :cond_22
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    goto/16 :goto_2

    :cond_23
    const/4 v2, -0x1

    if-eq v5, v2, :cond_24

    .line 1660
    iget-boolean v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    iput-boolean v0, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_savedIsStarred_:Z

    const/4 v2, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1661
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    .line 1668
    :cond_24
    iget-boolean v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_savedIsStarred_:Z

    iput-boolean v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    if-nez v2, :cond_25

    .line 1671
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v2, v3}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    .line 1674
    :cond_25
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v5, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_strength_:I

    const/4 v2, 0x1

    .line 1675
    iput-boolean v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_inRange_:Z

    goto/16 :goto_2

    :cond_26
    const/4 v2, 0x2

    if-eq v5, v3, :cond_27

    const/4 v2, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1435
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    :cond_27
    const/4 v3, 0x1

    if-ne v0, v3, :cond_28

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move v3, v6

    move v4, v8

    move v5, v9

    .line 1443
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/CollationRuleParser;->resetToTop(ZZIIB)I

    move-result v0

    return v0

    :cond_28
    const/4 v2, -0x1

    const/4 v5, 0x2

    goto/16 :goto_a

    :cond_29
    const/4 v2, -0x1

    if-ne v5, v2, :cond_2a

    .line 1578
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v2, v3}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    :cond_2a
    if-eqz v12, :cond_2d

    if-nez v13, :cond_2b

    .line 1583
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iput v3, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1585
    :cond_2b
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v2, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-eqz v2, :cond_2c

    .line 1589
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    iget-object v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v4, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    sub-int/2addr v3, v4

    iget v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1592
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v3, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v2, v3

    iput v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1594
    :cond_2c
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v3, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    goto :goto_6

    :cond_2d
    if-nez v13, :cond_2e

    .line 1598
    iget v6, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    :cond_2e
    if-eqz v8, :cond_2f

    .line 1601
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    sub-int v4, v3, v8

    invoke-virtual {v2, v4, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1604
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    add-int/2addr v2, v8

    iput v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    :cond_2f
    add-int/lit8 v8, v8, 0x1

    .line 1609
    :goto_6
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 1610
    iget-object v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v14

    const/16 v2, 0x27

    if-ne v14, v2, :cond_30

    .line 1612
    iget-object v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1613
    iget v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    add-int/2addr v2, v3

    iput v2, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    const/4 v2, -0x1

    const/4 v10, 0x0

    goto/16 :goto_9

    :cond_30
    const/4 v2, -0x1

    const/4 v10, 0x1

    goto/16 :goto_9

    :cond_31
    if-eq v5, v3, :cond_32

    const/4 v2, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1499
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    :cond_32
    const/4 v2, -0x1

    const v5, -0x21524111

    goto/16 :goto_a

    :cond_33
    const/4 v2, -0x1

    goto :goto_7

    :cond_34
    const/4 v2, -0x1

    if-ne v5, v2, :cond_35

    .line 1621
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isFrenchCollation_:Z

    goto :goto_a

    .line 1634
    :cond_35
    :goto_7
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iput v4, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixOffset_:I

    .line 1636
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    iput v4, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixLen_:I

    if-eqz v12, :cond_38

    if-nez v13, :cond_36

    .line 1640
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iput v4, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1642
    :cond_36
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v3, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    if-eqz v3, :cond_37

    .line 1643
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    iget-object v13, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v13, v13, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    sub-int/2addr v4, v13

    iget v13, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-virtual {v3, v4, v13}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1646
    iget-object v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1647
    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iget-object v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v4, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v3, v4

    iput v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1649
    :cond_37
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    const/4 v15, 0x1

    add-int/2addr v4, v15

    iput v4, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    goto :goto_8

    :cond_38
    const/4 v15, 0x1

    .line 1653
    :cond_39
    :goto_8
    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v3, v15

    iput v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 1654
    iget-object v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v14

    .line 1656
    invoke-static {v14}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v3

    if-nez v3, :cond_39

    :goto_9
    const/4 v13, 0x1

    goto :goto_a

    :cond_3a
    const/4 v2, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto :goto_a

    :cond_3b
    const/4 v2, -0x1

    :cond_3c
    const/4 v15, 0x1

    .line 1680
    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v3, v15

    iput v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 1681
    iget-object v4, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v14

    .line 1682
    invoke-static {v14}, Lcom/ibm/icu/text/CollationRuleParser;->isCharNewLine(C)Z

    move-result v3

    if-eqz v3, :cond_3c

    :goto_a
    if-eqz v13, :cond_3d

    const/16 v3, 0x27

    if-eq v14, v3, :cond_3d

    .line 1714
    iget-object v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1715
    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    goto :goto_b

    :cond_3d
    const/4 v4, 0x1

    .line 1718
    :goto_b
    iget v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v3, v4

    iput v3, v7, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v3, -0x1

    goto/16 :goto_0

    :cond_3e
    const/4 v2, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move v1, v5

    move v3, v6

    move v4, v8

    move v5, v10

    move v6, v9

    .line 1720
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x3b
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseScriptReorder()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 2334
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2335
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/16 v3, 0x5d

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    return-void

    .line 2339
    :cond_0
    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\\s+"

    const/4 v4, 0x0

    .line 2340
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 2342
    :goto_0
    array-length v5, v1

    if-ge v3, v5, :cond_3

    .line 2343
    aget-object v5, v1, v3

    .line 2344
    invoke-virtual {p0, v5}, Lcom/ibm/icu/text/CollationRuleParser;->findReorderingEntry(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v2, :cond_2

    const/16 v6, 0x100a

    .line 2346
    invoke-static {v6, v5}, Lcom/ibm/icu/lang/UCharacter;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v6

    if-ltz v6, :cond_1

    goto :goto_1

    .line 2348
    :cond_1
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-direct {v0, v1, v3}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0

    .line 2351
    :cond_2
    :goto_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2353
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [I

    iput-object v2, v1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_scriptOrder_:[I

    .line 2354
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_4

    .line 2355
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-object v1, v1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_scriptOrder_:[I

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method private final preprocessRules(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2271
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 2272
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5b

    if-ne v2, v3, :cond_5

    add-int/lit8 v2, v1, 0x1

    .line 2273
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-direct {p0, p1, v2, v3}, Lcom/ibm/icu/text/CollationRuleParser;->readOption(Ljava/lang/String;II)I

    move-result v2

    .line 2274
    iget v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    const/16 v4, 0xd

    if-ne v2, v4, :cond_1

    .line 2276
    invoke-direct {p0, p1, v3}, Lcom/ibm/icu/text/CollationRuleParser;->readAndSetUnicodeSet(Ljava/lang/String;I)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v2

    .line 2277
    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_copySet_:Lcom/ibm/icu/text/UnicodeSet;

    if-nez v3, :cond_0

    .line 2278
    iput-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_copySet_:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_1

    .line 2280
    :cond_0
    invoke-virtual {v3, v2}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_1

    :cond_1
    const/16 v4, 0xe

    if-ne v2, v4, :cond_3

    .line 2283
    invoke-direct {p0, p1, v3}, Lcom/ibm/icu/text/CollationRuleParser;->readAndSetUnicodeSet(Ljava/lang/String;I)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v2

    .line 2284
    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    if-nez v3, :cond_2

    .line 2285
    iput-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_1

    .line 2287
    :cond_2
    invoke-virtual {v3, v2}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_1

    :cond_3
    const/16 v4, 0x13

    if-ne v2, v4, :cond_5

    const/16 v2, 0x5d

    .line 2290
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v4, v2, -0x1

    .line 2291
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ibm/icu/util/ULocale;->forLanguageTag(Ljava/lang/String;)Lcom/ibm/icu/util/ULocale;

    move-result-object v3

    .line 2292
    invoke-virtual {v3}, Lcom/ibm/icu/util/ULocale;->getBaseName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "com/ibm/icu/impl/data/icudt48b/coll"

    invoke-static {v5, v4}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v4

    const-string v5, "collation"

    .line 2295
    invoke-virtual {v3, v5}, Lcom/ibm/icu/util/ULocale;->getKeywordValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    const-string/jumbo v3, "standard"

    :cond_4
    const-string v5, "collations"

    .line 2300
    invoke-virtual {v4, v5}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v3

    const-string v4, "Sequence"

    invoke-virtual {v3, v4}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ibm/icu/util/UResourceBundle;->getString()Ljava/lang/String;

    move-result-object v3

    .line 2305
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_5
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-object p1
.end method

.method private processNextCodePointInRange()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1282
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentRangeCp_:I

    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    .line 1283
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentRangeCp_:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 1285
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iput v2, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1286
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v0, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    .line 1288
    iget v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 1289
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentRangeCp_:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentRangeCp_:I

    .line 1290
    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastRangeCp_:I

    if-le v0, v2, :cond_1

    const/4 v0, 0x0

    .line 1293
    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_inRange_:Z

    .line 1297
    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentStarredCharIndex_:I

    iget v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastStarredCharIndex_:I

    if-gt v2, v3, :cond_0

    .line 1298
    iput-boolean v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    goto :goto_0

    .line 1300
    :cond_0
    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    goto :goto_0

    .line 1303
    :cond_1
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_previousCp_:I

    .line 1305
    :goto_0
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    return v0
.end method

.method private processNextTokenInTheStarredList()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1317
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentStarredCharIndex_:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->codePointAt(I)I

    move-result v0

    .line 1318
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    .line 1320
    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v1, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    .line 1321
    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentStarredCharIndex_:I

    iput v3, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    .line 1322
    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentStarredCharIndex_:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_currentStarredCharIndex_:I

    .line 1326
    iget v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_lastStarredCharIndex_:I

    if-le v2, v1, :cond_0

    const/4 v1, 0x0

    .line 1327
    iput-boolean v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    .line 1329
    :cond_0
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_previousCp_:I

    .line 1330
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    return v0
.end method

.method private readAndSetOption()B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 2093
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 2094
    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    iget v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionEnd_:I

    invoke-direct {p0, v2, v0, v3}, Lcom/ibm/icu/text/CollationRuleParser;->readOption(Ljava/lang/String;II)I

    move-result v2

    .line 2096
    iget v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    if-gez v2, :cond_0

    .line 2099
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v4, v0}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    :cond_0
    const/4 v0, 0x7

    const/4 v4, 0x0

    const/16 v5, 0x10

    if-ge v2, v0, :cond_3

    if-eqz v3, :cond_2

    .line 2104
    :goto_0
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$100(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-ge v4, v0, :cond_2

    .line 2106
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$100(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v4

    .line 2107
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v3

    .line 2108
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v1, :cond_1

    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-virtual {v6, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2111
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v1, v1, v2

    invoke-static {v1}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$200(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)I

    move-result v1

    sget-object v3, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v2, v3, v2

    invoke-static {v2}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$300(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[I

    move-result-object v2

    aget v2, v2, v4

    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/text/CollationRuleParser;->setOptions(Lcom/ibm/icu/text/CollationRuleParser$OptionSet;II)V

    return v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2117
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    goto/16 :goto_3

    :cond_3
    if-ne v2, v0, :cond_4

    const/16 v0, 0x18

    return v0

    :cond_4
    const/16 v0, 0x8

    if-ne v2, v0, :cond_5

    return v5

    :cond_5
    const/16 v0, 0x9

    if-ne v2, v0, :cond_8

    if-eqz v3, :cond_7

    .line 2127
    :goto_1
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$100(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-ge v4, v0, :cond_7

    .line 2129
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$100(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v4

    .line 2130
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v3

    .line 2131
    iget-object v7, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v6, :cond_6

    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v3

    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2135
    sget-object v0, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$300(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[I

    move-result-object v0

    aget v0, v0, v4

    add-int/2addr v0, v1

    or-int/2addr v0, v5

    int-to-byte v0, v0

    return v0

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 2141
    :cond_7
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    goto :goto_3

    :cond_8
    const/16 v0, 0x14

    const/16 v6, 0xa

    if-ne v2, v6, :cond_9

    .line 2146
    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput-char v4, v1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    return v0

    :cond_9
    const/16 v7, 0xd

    if-ge v2, v7, :cond_c

    .line 2150
    :goto_2
    sget-object v7, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v7, v7, v2

    invoke-static {v7}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$100(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[Ljava/lang/String;

    move-result-object v7

    array-length v7, v7

    if-ge v4, v7, :cond_b

    .line 2151
    sget-object v7, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    aget-object v7, v7, v2

    invoke-static {v7}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$100(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v4

    .line 2152
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v8, v3

    .line 2153
    iget-object v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v8, :cond_a

    iget-object v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-virtual {v9, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 2156
    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    sub-int/2addr v2, v6

    shl-int/lit8 v1, v4, 0x1

    add-int/2addr v2, v1

    int-to-char v1, v2

    iput-char v1, v3, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    return v0

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 2160
    :cond_b
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    goto :goto_3

    :cond_c
    if-eq v2, v7, :cond_f

    const/16 v0, 0xe

    if-ne v2, v0, :cond_d

    goto :goto_4

    :cond_d
    if-ne v2, v5, :cond_e

    .line 2178
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    .line 2179
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationRuleParser;->parseScriptReorder()V

    return v5

    .line 2183
    :cond_e
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    :goto_3
    return v5

    .line 2165
    :cond_f
    :goto_4
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v0, 0x1

    .line 2166
    :goto_5
    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    iget-object v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-ge v2, v3, :cond_12

    if-eqz v0, :cond_12

    .line 2167
    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    const/16 v3, 0x5b

    if-ne v2, v3, :cond_10

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 2169
    :cond_10
    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    const/16 v3, 0x5d

    if-ne v2, v3, :cond_11

    add-int/lit8 v0, v0, -0x1

    .line 2172
    :cond_11
    :goto_6
    iget v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    goto :goto_5

    .line 2174
    :cond_12
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionEnd_:I

    return v5
.end method

.method private readAndSetUnicodeSet(Ljava/lang/String;I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 2030
    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    const/4 v2, 0x1

    :goto_1
    add-int v3, p2, v0

    .line 2037
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    if-eqz v2, :cond_3

    .line 2038
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v1, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2040
    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5d

    if-ne v3, v4, :cond_2

    add-int/lit8 v2, v2, -0x1

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    if-nez v2, :cond_4

    const-string v0, "]"

    .line 2047
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_5

    .line 2048
    :cond_4
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_rules_:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    .line 2050
    :cond_5
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p1, p2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ibm/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private readOption(Ljava/lang/String;II)I
    .locals 5

    const/4 v0, 0x0

    .line 2060
    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    .line 2062
    :goto_0
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 2063
    aget-object v1, v1, v0

    invoke-static {v1}, Lcom/ibm/icu/text/CollationRuleParser$TokenOption;->access$000(Lcom/ibm/icu/text/CollationRuleParser$TokenOption;)Ljava/lang/String;

    move-result-object v1

    .line 2064
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 2065
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int v4, p2, v2

    if-le v3, v4, :cond_0

    invoke-virtual {p1, p2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sub-int p2, p3, p2

    if-le p2, v2, :cond_1

    .line 2069
    iput v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    .line 2071
    :goto_1
    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    if-ge p2, p3, :cond_1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 2073
    iget p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_optionarg_:I

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2080
    :cond_1
    sget-object p1, Lcom/ibm/icu/text/CollationRuleParser;->RULES_OPTIONS_:[Lcom/ibm/icu/text/CollationRuleParser$TokenOption;

    array-length p1, p1

    if-ne v0, p1, :cond_2

    const/4 v0, -0x1

    :cond_2
    return v0
.end method

.method private resetToTop(ZZIIB)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1336
    iget-object p1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    const/4 v0, 0x5

    iput-char v0, p1, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    .line 1337
    invoke-direct {p0}, Lcom/ibm/icu/text/CollationRuleParser;->doSetTop()Z

    move-result v3

    const v2, -0x21524111

    move-object v1, p0

    move v4, p3

    move v5, p4

    move v6, p2

    move v7, p5

    .line 1338
    invoke-direct/range {v1 .. v7}, Lcom/ibm/icu/text/CollationRuleParser;->doEndParseNextToken(IZIIZI)I

    move-result p1

    return p1
.end method

.method private setOptions(Lcom/ibm/icu/text/CollationRuleParser$OptionSet;II)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x11

    packed-switch p2, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    if-ne p3, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2198
    :goto_0
    iput-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isHiragana4_:Z

    goto :goto_4

    .line 2224
    :pswitch_1
    iput p3, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_strength_:I

    goto :goto_4

    :pswitch_2
    if-ne p3, v2, :cond_1

    const/16 p3, 0x11

    .line 2221
    :cond_1
    iput p3, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_decomposition_:I

    goto :goto_4

    :pswitch_3
    if-ne p3, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 2214
    :goto_1
    iput-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isCaseLevel_:Z

    goto :goto_4

    .line 2211
    :pswitch_4
    iput p3, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_caseFirst_:I

    goto :goto_4

    :pswitch_5
    const/16 p2, 0x14

    if-ne p3, p2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    .line 2206
    :goto_2
    iput-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isAlternateHandlingShifted_:Z

    goto :goto_4

    :pswitch_6
    if-ne p3, v2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    .line 2202
    :goto_3
    iput-boolean v0, p1, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isFrenchCollation_:Z

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final throwParseException(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1158
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1159
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1160
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Parse error occurred in rule at offset "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1162
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n after the prefix \""

    .line 1163
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1164
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\" before the suffix \""

    .line 1165
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1166
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1167
    new-instance p0, Ljava/text/ParseException;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method


# virtual methods
.method assembleTokenList()I
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 736
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    const/4 v1, -0x1

    iput v1, v0, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_strength_:I

    .line 737
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v2, 0x0

    .line 740
    iput-boolean v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    const/4 v3, 0x0

    move-object v4, v3

    const/4 v5, 0x0

    .line 742
    :goto_0
    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    const/4 v7, 0x1

    if-lt v6, v0, :cond_2

    iget-boolean v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_isStarred_:Z

    if-eqz v6, :cond_0

    goto :goto_1

    .line 1141
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    if-lez v0, :cond_1

    iget-object v1, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    sub-int/2addr v0, v7

    aget-object v0, v1, v0

    iget-object v0, v0, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-nez v0, :cond_1

    .line 1143
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    sub-int/2addr v0, v7

    iput v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    .line 1145
    :cond_1
    iget v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    return v0

    .line 743
    :cond_2
    :goto_1
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v2, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixOffset_:I

    if-nez v4, :cond_3

    const/4 v6, 0x1

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    .line 744
    :goto_2
    invoke-direct {p0, v6}, Lcom/ibm/icu/text/CollationRuleParser;->parseNextToken(Z)I

    move-result v6

    if-gez v6, :cond_4

    goto :goto_0

    .line 748
    :cond_4
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_flags_:C

    and-int/lit8 v8, v6, 0x8

    if-eqz v8, :cond_5

    const/4 v8, 0x1

    goto :goto_3

    :cond_5
    const/4 v8, 0x0

    :goto_3
    and-int/lit8 v9, v6, 0x4

    if-eqz v9, :cond_6

    const/4 v9, 0x1

    goto :goto_4

    :cond_6
    const/4 v9, 0x0

    :goto_4
    if-eqz v4, :cond_7

    .line 753
    iget v10, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    goto :goto_5

    :cond_7
    const/4 v10, -0x1

    .line 755
    :goto_5
    iget-object v11, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v12, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v12, v12, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    shl-int/lit8 v12, v12, 0x18

    iget-object v13, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v13, v13, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    or-int/2addr v12, v13

    iput v12, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 757
    iget-object v11, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v12, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iput-object v12, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    .line 760
    iget-object v11, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_hashTable_:Ljava/util/Map;

    iget-object v12, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 761
    iget-object v12, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v12, v12, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_strength_:I

    const v13, -0x21524111

    if-eq v12, v13, :cond_20

    if-nez v4, :cond_8

    .line 764
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    :cond_8
    if-nez v11, :cond_9

    .line 769
    new-instance v11, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {v11}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    .line 770
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iput-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    .line 771
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    shl-int/lit8 v6, v6, 0x18

    iget-object v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v9, v9, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    or-int/2addr v6, v9

    iput v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 773
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixLen_:I

    shl-int/lit8 v6, v6, 0x18

    iget-object v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v9, v9, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixOffset_:I

    or-int/2addr v6, v9

    iput v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_prefix_:I

    .line 776
    iput v7, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_polarity_:I

    .line 777
    iput-object v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 778
    iput-object v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 779
    iput v2, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_CELength_:I

    .line 780
    iput v2, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expCELength_:I

    .line 781
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_hashTable_:Ljava/util/Map;

    invoke-interface {v6, v11, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 785
    :cond_9
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-eq v6, v13, :cond_d

    if-eq v4, v11, :cond_d

    .line 790
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_b

    .line 791
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iget v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-le v6, v9, :cond_a

    .line 793
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iput v9, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    .line 796
    :cond_a
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v9, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_6

    .line 802
    :cond_b
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v9, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 807
    :goto_6
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_c

    .line 808
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v9, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_7

    .line 814
    :cond_c
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v9, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 817
    :goto_7
    iput-object v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 818
    iput-object v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 821
    :cond_d
    :goto_8
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_strength_:I

    iput v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    .line 822
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iput-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    if-eq v10, v13, :cond_15

    .line 826
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-nez v6, :cond_e

    goto :goto_d

    :cond_e
    if-eq v11, v4, :cond_14

    .line 871
    iget v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_polarity_:I

    iget v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_polarity_:I

    if-ne v6, v9, :cond_11

    .line 874
    :goto_9
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_f

    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iget v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-le v6, v9, :cond_f

    .line 875
    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_9

    .line 877
    :cond_f
    iput-object v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 878
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_10

    .line 879
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_a

    .line 882
    :cond_10
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 884
    :goto_a
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 885
    iput-object v11, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto/16 :goto_10

    .line 890
    :cond_11
    :goto_b
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_12

    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iget v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-le v6, v9, :cond_12

    .line 891
    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_b

    .line 893
    :cond_12
    iput-object v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 894
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_13

    .line 895
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_c

    .line 898
    :cond_13
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 901
    :goto_c
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 902
    iput-object v11, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_10

    .line 907
    :cond_14
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-ge v10, v6, :cond_1a

    .line 908
    iput v10, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    goto :goto_10

    .line 829
    :cond_15
    :goto_d
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-nez v6, :cond_16

    .line 830
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 831
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_10

    .line 835
    :cond_16
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iget v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-gt v6, v9, :cond_17

    .line 837
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 839
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 840
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 841
    iput-object v3, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_10

    .line 844
    :cond_17
    iget-object v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 847
    :goto_e
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_18

    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    iget v9, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-le v6, v9, :cond_18

    .line 848
    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_e

    .line 850
    :cond_18
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_19

    .line 851
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_f

    .line 854
    :cond_19
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iput-object v11, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_last_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 857
    :goto_f
    iput-object v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 858
    iget-object v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iput-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 859
    iput-object v11, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    :cond_1a
    :goto_10
    if-ne v8, v7, :cond_1b

    .line 913
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-nez v6, :cond_1b

    .line 915
    iput-object v11, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_variableTop_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 922
    :cond_1b
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionLen_:I

    shl-int/lit8 v6, v6, 0x18

    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v8, v8, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionOffset_:I

    or-int/2addr v6, v8

    iput v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    if-eqz v5, :cond_1f

    .line 925
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-nez v6, :cond_1c

    const/4 v5, 0x0

    goto :goto_11

    .line 929
    :cond_1c
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    if-nez v6, :cond_1d

    .line 932
    iput v5, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    goto :goto_11

    :cond_1d
    const v6, 0xffffff

    and-int/2addr v6, v5

    ushr-int/lit8 v8, v5, 0x18

    if-lez v8, :cond_1e

    .line 940
    iget-object v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    add-int v10, v6, v8

    invoke-virtual {v9, v6, v10}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 943
    :cond_1e
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionOffset_:I

    .line 944
    iget-object v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v10, v10, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionLen_:I

    add-int/2addr v10, v6

    invoke-virtual {v9, v6, v10}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 946
    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionLen_:I

    add-int/2addr v6, v8

    shl-int/lit8 v6, v6, 0x18

    iget v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    or-int/2addr v6, v9

    iput v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_expansion_:I

    .line 949
    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    iget-object v9, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v9, v9, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_extensionLen_:I

    add-int/2addr v8, v9

    add-int/2addr v6, v8

    iput v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_extraCurrent_:I

    .line 957
    :cond_1f
    :goto_11
    iget-char v6, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_flags_:C

    and-int/lit8 v6, v6, 0x3

    if-eqz v6, :cond_2e

    .line 958
    iget-char v4, v4, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_flags_:C

    and-int/lit8 v4, v4, 0x3

    sub-int/2addr v4, v7

    .line 959
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-eq v4, v6, :cond_2e

    .line 960
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    invoke-static {v4, v6}, Lcom/ibm/icu/text/CollationRuleParser;->throwParseException(Ljava/lang/String;I)V

    goto/16 :goto_18

    :cond_20
    if-eqz v4, :cond_21

    if-ne v10, v13, :cond_21

    .line 970
    iget v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    if-lez v4, :cond_21

    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    add-int/lit8 v4, v4, -0x1

    aget-object v4, v8, v4

    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-nez v4, :cond_21

    .line 971
    iget v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    sub-int/2addr v4, v7

    iput v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    :cond_21
    if-nez v11, :cond_23

    .line 977
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v4, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    :goto_12
    if-le v4, v7, :cond_22

    if-nez v11, :cond_22

    add-int/lit8 v4, v4, -0x1

    .line 981
    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    shl-int/lit8 v10, v4, 0x18

    iget-object v11, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v11, v11, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    or-int/2addr v10, v11

    iput v10, v8, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_source_:I

    .line 983
    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v10, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iput-object v10, v8, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_rules_:Ljava/lang/StringBuilder;

    .line 984
    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_hashTable_:Ljava/util/Map;

    iget-object v10, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_utilToken_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_12

    :cond_22
    if-eqz v11, :cond_23

    .line 987
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v5, v5, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    sub-int/2addr v5, v4

    shl-int/lit8 v5, v5, 0x18

    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v8, v8, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    add-int/2addr v8, v4

    or-int/2addr v5, v8

    :cond_23
    and-int/lit8 v4, v6, 0x3

    if-eqz v4, :cond_2a

    if-nez v9, :cond_28

    add-int/lit8 v4, v4, -0x1

    if-eqz v11, :cond_27

    .line 997
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-eq v6, v13, :cond_27

    .line 1002
    :goto_13
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-le v6, v4, :cond_24

    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v6, :cond_24

    .line 1003
    iget-object v11, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_13

    .line 1006
    :cond_24
    iget v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-ne v6, v4, :cond_26

    .line 1007
    iget-object v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    if-eqz v4, :cond_25

    .line 1008
    iget-object v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_previous_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_14

    .line 1011
    :cond_25
    iget-object v4, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v4, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_reset_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_14

    .line 1016
    :cond_26
    iget-object v6, v11, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_listHeader_:Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget-object v6, v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_reset_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 1018
    invoke-direct {p0, v6, v4}, Lcom/ibm/icu/text/CollationRuleParser;->getVirginBefore(Lcom/ibm/icu/text/CollationRuleParser$Token;I)Lcom/ibm/icu/text/CollationRuleParser$Token;

    move-result-object v4

    goto :goto_14

    .line 1023
    :cond_27
    invoke-direct {p0, v11, v4}, Lcom/ibm/icu/text/CollationRuleParser;->getVirginBefore(Lcom/ibm/icu/text/CollationRuleParser$Token;I)Lcom/ibm/icu/text/CollationRuleParser$Token;

    move-result-object v4

    :goto_14
    move-object v11, v4

    goto/16 :goto_16

    .line 1030
    :cond_28
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    new-instance v8, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    invoke-direct {v8}, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;-><init>()V

    aput-object v8, v5, v6

    .line 1031
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v6

    iput v2, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousCE_:I

    .line 1032
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v6

    iput v2, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousContCE_:I

    .line 1033
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v6

    iput-boolean v7, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_indirect_:Z

    add-int/lit8 v4, v4, -0x1

    .line 1038
    sget-object v5, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    aget-object v5, v5, v6

    iget v5, v5, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startCE_:I

    .line 1040
    sget-object v6, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v8, v8, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    aget-object v6, v6, v8

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startContCE_:I

    const/4 v8, 0x2

    new-array v8, v8, [I

    ushr-int/lit8 v9, v5, 0x18

    .line 1043
    sget-object v10, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget v10, v10, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MIN_:I

    if-lt v9, v10, :cond_29

    sget-object v10, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget v10, v10, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MAX_:I

    if-gt v9, v10, :cond_29

    const/high16 v4, -0x10000

    and-int/2addr v5, v4

    and-int/2addr v6, v4

    shr-int/lit8 v6, v6, 0x10

    or-int/2addr v5, v6

    .line 1046
    sget-object v6, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    invoke-virtual {v6, v5}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getRawFromImplicit(I)I

    move-result v5

    .line 1047
    sget-object v6, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    sub-int/2addr v5, v7

    invoke-virtual {v6, v5}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getImplicitFromRaw(I)I

    move-result v5

    and-int v6, v5, v4

    or-int/lit16 v6, v6, 0x505

    aput v6, v8, v2

    shl-int/lit8 v5, v5, 0x10

    and-int/2addr v4, v5

    or-int/lit16 v4, v4, 0xc0

    aput v4, v8, v7

    goto :goto_15

    .line 1051
    :cond_29
    sget-object v9, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->INVERSE_UCA_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;

    .line 1053
    invoke-virtual {v9, v5, v6, v4, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->getInversePrevCE(III[I)I

    .line 1056
    :goto_15
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    aget v5, v8, v2

    iput v5, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 1057
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    aget v5, v8, v7

    iput v5, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 1058
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    .line 1059
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextContCE_:I

    .line 1061
    new-instance v11, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {v11}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    .line 1062
    invoke-direct {p0, v2, v11}, Lcom/ibm/icu/text/CollationRuleParser;->initAReset(ILcom/ibm/icu/text/CollationRuleParser$Token;)I

    move-result v5

    const/4 v9, 0x0

    :cond_2a
    :goto_16
    if-nez v11, :cond_2e

    .line 1071
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v6, v4, v5

    if-nez v6, :cond_2b

    .line 1072
    new-instance v6, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    invoke-direct {v6}, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;-><init>()V

    aput-object v6, v4, v5

    :cond_2b
    if-nez v9, :cond_2d

    .line 1084
    sget-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget-object v7, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v7, v7, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget-object v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v8, v8, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v7, v8

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationElementIterator(Ljava/lang/String;)Lcom/ibm/icu/text/CollationElementIterator;

    move-result-object v4

    .line 1090
    invoke-virtual {v4}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v5

    .line 1092
    invoke-virtual {v4}, Lcom/ibm/icu/text/CollationElementIterator;->getOffset()I

    move-result v6

    iget-object v7, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v7, v7, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    add-int/2addr v6, v7

    .line 1094
    invoke-virtual {v4}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v4

    .line 1096
    iget-object v7, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v8, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v7, v7, v8

    and-int/lit16 v5, v5, -0xc1

    iput v5, v7, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 1098
    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v5

    if-eqz v5, :cond_2c

    .line 1099
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v7, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v7

    iput v4, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    goto :goto_17

    .line 1103
    :cond_2c
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 1105
    :goto_17
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    .line 1106
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextContCE_:I

    .line 1107
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousCE_:I

    .line 1108
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousContCE_:I

    .line 1109
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput-boolean v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_indirect_:Z

    .line 1110
    new-instance v4, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {v4}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    .line 1111
    invoke-direct {p0, v6, v4}, Lcom/ibm/icu/text/CollationRuleParser;->initAReset(ILcom/ibm/icu/text/CollationRuleParser$Token;)I

    move-result v5

    goto/16 :goto_0

    .line 1115
    :cond_2d
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousCE_:I

    .line 1116
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput v2, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_previousContCE_:I

    .line 1117
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v4, v4, v5

    iput-boolean v7, v4, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_indirect_:Z

    .line 1118
    sget-object v4, Lcom/ibm/icu/text/CollationRuleParser;->INDIRECT_BOUNDARIES_:[Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget-char v5, v5, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_indirectIndex_:C

    aget-object v4, v4, v5

    .line 1120
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v6

    iget v6, v4, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startCE_:I

    iput v6, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 1122
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v6

    iget v6, v4, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_startContCE_:I

    iput v6, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 1124
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v6

    iget v6, v4, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_limitCE_:I

    iput v6, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    .line 1126
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_listHeader_:[Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;

    iget v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_resultLength_:I

    aget-object v5, v5, v6

    iget v4, v4, Lcom/ibm/icu/text/CollationRuleParser$IndirectBoundaries;->m_limitContCE_:I

    iput v4, v5, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextContCE_:I

    .line 1128
    new-instance v4, Lcom/ibm/icu/text/CollationRuleParser$Token;

    invoke-direct {v4}, Lcom/ibm/icu/text/CollationRuleParser$Token;-><init>()V

    .line 1129
    invoke-direct {p0, v2, v4}, Lcom/ibm/icu/text/CollationRuleParser;->initAReset(ILcom/ibm/icu/text/CollationRuleParser$Token;)I

    move-result v5

    goto/16 :goto_0

    :cond_2e
    :goto_18
    move-object v4, v11

    goto/16 :goto_0
.end method

.method findReorderingEntry(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 2325
    :goto_0
    sget-object v1, Lcom/ibm/icu/text/CollationRuleParser;->ReorderingTokensArray:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 2326
    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit16 v0, v0, 0x1000

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method getTailoredSet()Lcom/ibm/icu/text/UnicodeSet;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 2234
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    .line 2236
    new-instance v1, Lcom/ibm/icu/text/CanonicalIterator;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/CanonicalIterator;-><init>(Ljava/lang/String;)V

    .line 2238
    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    const/4 v3, -0x1

    iput v3, v2, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_strength_:I

    .line 2239
    iget-object v2, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 2242
    :goto_0
    iget v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_current_:I

    if-ge v5, v2, :cond_3

    .line 2243
    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iput v3, v5, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_prefixOffset_:I

    .line 2244
    invoke-direct {p0, v4}, Lcom/ibm/icu/text/CollationRuleParser;->parseNextToken(Z)I

    move-result v5

    if-gez v5, :cond_0

    goto :goto_0

    .line 2251
    :cond_0
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v4, v4, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_strength_:I

    const v5, -0x21524111

    if-eq v4, v5, :cond_2

    .line 2252
    iget-object v4, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_source_:Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v5, v5, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget-object v6, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v6, v6, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsOffset_:I

    iget-object v7, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_parsedToken_:Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;

    iget v7, v7, Lcom/ibm/icu/text/CollationRuleParser$ParsedToken;->m_charsLen_:I

    add-int/2addr v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/ibm/icu/text/CanonicalIterator;->setSource(Ljava/lang/String;)V

    .line 2255
    invoke-virtual {v1}, Lcom/ibm/icu/text/CanonicalIterator;->next()Ljava/lang/String;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_2

    .line 2257
    sget-object v5, Lcom/ibm/icu/text/Normalizer;->FCD:Lcom/ibm/icu/text/Normalizer$Mode;

    invoke-static {v4, v5, v3}, Lcom/ibm/icu/text/Normalizer;->quickCheck(Ljava/lang/String;Lcom/ibm/icu/text/Normalizer$Mode;I)Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    move-result-object v5

    sget-object v6, Lcom/ibm/icu/text/Normalizer;->NO:Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    if-eq v5, v6, :cond_1

    .line 2258
    invoke-virtual {v0, v4}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 2260
    :cond_1
    invoke-virtual {v1}, Lcom/ibm/icu/text/CanonicalIterator;->next()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method setDefaultOptionsInCollator(Lcom/ibm/icu/text/RuleBasedCollator;)V
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_strength_:I

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultStrength_:I

    .line 303
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_decomposition_:I

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultDecomposition_:I

    .line 304
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-boolean v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isFrenchCollation_:Z

    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsFrenchCollation_:Z

    .line 305
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-boolean v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isAlternateHandlingShifted_:Z

    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsAlternateHandlingShifted_:Z

    .line 307
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-boolean v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isCaseLevel_:Z

    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsCaseLevel_:Z

    .line 308
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_caseFirst_:I

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultCaseFirst_:I

    .line 309
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-boolean v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_isHiragana4_:Z

    iput-boolean v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsHiragana4_:Z

    .line 310
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_variableTopValue_:I

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultVariableTopValue_:I

    .line 311
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-object v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_scriptOrder_:[I

    if-eqz v0, :cond_0

    .line 312
    iget-object v0, p0, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iget-object v0, v0, Lcom/ibm/icu/text/CollationRuleParser$OptionSet;->m_scriptOrder_:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultReorderCodes_:[I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 314
    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultReorderCodes_:[I

    :goto_0
    return-void
.end method
