.class public final Lcom/ibm/icu/text/RuleBasedCollator;
.super Lcom/ibm/icu/text/Collator;
.source "RuleBasedCollator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;,
        Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;,
        Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;,
        Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;,
        Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;,
        Lcom/ibm/icu/text/RuleBasedCollator$DataManipulate;,
        Lcom/ibm/icu/text/RuleBasedCollator$Attribute;,
        Lcom/ibm/icu/text/RuleBasedCollator$AttributeValue;,
        Lcom/ibm/icu/text/RuleBasedCollator$contContext;
    }
.end annotation


# static fields
.field private static final BAIL_OUT_CE_:I = -0x1000000

.field private static final BOTTOM_COUNT_2_:I = 0x40

.field static final BYTE_COMMON_:B = 0x5t

.field private static final BYTE_FIRST_NON_LATIN_PRIMARY_:B = 0x5bt

.field static final BYTE_FIRST_TAILORED_:B = 0x4t

.field private static final BYTE_SHIFT_PREFIX_:B = 0x3t

.field private static final BYTE_UNSHIFTED_MAX_:B = -0x1t

.field static final BYTE_UNSHIFTED_MIN_:B = 0x3t

.field private static final CASE_SWITCH_:I = 0xc0

.field private static final CE_BUFFER_SIZE_:I = 0x200

.field static final CE_CASE_BIT_MASK_:I = 0xc0

.field private static final CE_CASE_MASK_3_:I = 0xff

.field static final CE_CONTINUATION_MARKER_:I = 0xc0

.field private static final CE_CONTINUATION_TAG_:I = 0xc0

.field private static final CE_KEEP_CASE_:I = 0xff

.field static final CE_PRIMARY_MASK_:I = -0x10000

.field static final CE_PRIMARY_SHIFT_:I = 0x10

.field private static final CE_REMOVE_CASE_:I = 0x3f

.field private static final CE_REMOVE_CONTINUATION_MASK_:I = -0xc1

.field static final CE_SECONDARY_MASK_:I = 0xff00

.field static final CE_SECONDARY_SHIFT_:I = 0x8

.field static final CE_SPECIAL_FLAG_:I = -0x10000000

.field static final CE_SURROGATE_TAG_:I = 0x5

.field static final CE_TAG_MASK_:I = 0xf000000

.field static final CE_TAG_SHIFT_:I = 0x18

.field static final CE_TERTIARY_MASK_:I = 0xff

.field static final CODAN_PLACEHOLDER:B = 0x12t

.field private static final COMMON_2_:I = 0x5

.field static final COMMON_BOTTOM_2_:I = 0x5

.field static final COMMON_BOTTOM_3:I = 0x5

.field private static final COMMON_BOTTOM_3_:I = 0x5

.field private static final COMMON_BOTTOM_CASE_SWITCH_LOWER_3_:I = 0x5

.field private static final COMMON_BOTTOM_CASE_SWITCH_UPPER_3_:I = 0x86

.field private static final COMMON_NORMAL_3_:I = 0x5

.field static final COMMON_TOP_2_:I = 0x86

.field private static final COMMON_TOP_CASE_SWITCH_LOWER_3_:I = 0x45

.field private static final COMMON_TOP_CASE_SWITCH_OFF_3_:I = 0x85

.field private static final COMMON_TOP_CASE_SWITCH_UPPER_3_:I = 0xc5

.field private static final COMMON_UPPER_FIRST_3_:I = 0xc5

.field private static final DEFAULT_MIN_HEURISTIC_:I = 0x300

.field private static final ENDOFLATINONERANGE_:I = 0xff

.field private static final FLAG_BIT_MASK_CASE_SWITCH_OFF_:I = 0x80

.field private static final FLAG_BIT_MASK_CASE_SWITCH_ON_:I = 0x40

.field private static final HEURISTIC_MASK_:C = '\u0007'

.field private static final HEURISTIC_OVERFLOW_MASK_:C = '\u1fff'

.field private static final HEURISTIC_OVERFLOW_OFFSET_:C = '\u0100'

.field private static final HEURISTIC_SHIFT_:I = 0x3

.field private static final HEURISTIC_SIZE_:C = '\u0420'

.field private static final LAST_BYTE_MASK_:I = 0xff

.field private static final LATINONETABLELEN_:I = 0x131

.field static LEADBYTE_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants; = null

.field private static final NO_CASE_SWITCH_:I = 0x0

.field private static final PROPORTION_2_:D = 0.5

.field private static final PROPORTION_3_:D = 0.667

.field private static final SORT_BUFFER_INIT_SIZE_:I = 0x80

.field private static final SORT_BUFFER_INIT_SIZE_1_:I = 0x400

.field private static final SORT_BUFFER_INIT_SIZE_2_:I = 0x80

.field private static final SORT_BUFFER_INIT_SIZE_3_:I = 0x80

.field private static final SORT_BUFFER_INIT_SIZE_4_:I = 0x80

.field private static final SORT_BUFFER_INIT_SIZE_CASE_:I = 0x20

.field private static final SORT_CASE_BYTE_START_:B = -0x80t

.field private static final SORT_CASE_SHIFT_START_:B = 0x7t

.field static final SORT_LEVEL_TERMINATOR_:B = 0x1t

.field private static final TOP_COUNT_2_:I = 0x40

.field private static final TOTAL_2_:I = 0x80

.field static final UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

.field static final UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

.field static final UCA_CONTRACTIONS_:[C

.field private static UCA_INIT_COMPLETE:Z = false

.field private static final UCOL_REORDER_CODE_IGNORE:I = 0x1006

.field static final impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

.field static final maxImplicitPrimary:I = 0xe4

.field static final maxRegularPrimary:I = 0x7a

.field static final minImplicitPrimary:I = 0xe0


# instance fields
.field private collationBuffer:Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

.field private frozenLock:Ljava/util/concurrent/locks/Lock;

.field latinOneCEs_:[I

.field latinOneFailed_:Z

.field latinOneRegenTable_:Z

.field latinOneTableLen_:I

.field latinOneUse_:Z

.field m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

.field m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

.field m_UCD_version_:Lcom/ibm/icu/util/VersionInfo;

.field private m_addition3_:I

.field private m_bottom3_:I

.field private m_bottomCount3_:I

.field m_caseFirst_:I

.field private m_caseSwitch_:I

.field private m_common3_:I

.field m_contractionCE_:[I

.field m_contractionEnd_:[B

.field m_contractionIndex_:[C

.field m_contractionOffset_:I

.field m_defaultCaseFirst_:I

.field m_defaultDecomposition_:I

.field m_defaultIsAlternateHandlingShifted_:Z

.field m_defaultIsCaseLevel_:Z

.field m_defaultIsFrenchCollation_:Z

.field m_defaultIsHiragana4_:Z

.field m_defaultIsNumericCollation_:Z

.field m_defaultReorderCodes_:[I

.field m_defaultStrength_:I

.field m_defaultVariableTopValue_:I

.field m_expansionEndCEMaxSize_:[B

.field m_expansionEndCE_:[I

.field m_expansionOffset_:I

.field m_expansion_:[I

.field private m_isAlternateHandlingShifted_:Z

.field private m_isCaseLevel_:Z

.field private m_isFrenchCollation_:Z

.field m_isHiragana4_:Z

.field m_isJamoSpecial_:Z

.field m_isNumericCollation_:Z

.field private m_isSimple3_:Z

.field private m_leadBytePermutationTable_:[B

.field m_leadByteToScripts:I

.field private m_mask3_:I

.field m_minContractionEnd_:C

.field m_minUnsafe_:C

.field private transient m_reallocLatinOneCEs_:Z

.field m_reorderCodes_:[I

.field m_rules_:Ljava/lang/String;

.field m_scriptToLeadBytes:I

.field private m_top3_:I

.field private m_topCount3_:I

.field m_trie_:Lcom/ibm/icu/impl/IntTrie;

.field m_unsafe_:[B

.field m_variableTopValue_:I

.field m_version_:Lcom/ibm/icu/util/VersionInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x0

    .line 1990
    :try_start_0
    new-instance v1, Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {v1}, Lcom/ibm/icu/text/RuleBasedCollator;-><init>()V
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9

    .line 1991
    :try_start_1
    new-instance v2, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    invoke-direct {v2}, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;-><init>()V
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6

    .line 1992
    :try_start_2
    new-instance v3, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;

    invoke-direct {v3}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;-><init>()V
    :try_end_2
    .catch Ljava/util/MissingResourceException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4

    .line 1993
    :try_start_3
    invoke-static {v1, v2, v3}, Lcom/ibm/icu/text/CollatorReader;->read(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;)[C

    move-result-object v4
    :try_end_3
    .catch Ljava/util/MissingResourceException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 1996
    :try_start_4
    new-instance v5, Lcom/ibm/icu/impl/ImplicitCEGenerator;

    const/16 v6, 0xe0

    const/16 v7, 0xe4

    invoke-direct {v5, v6, v7}, Lcom/ibm/icu/impl/ImplicitCEGenerator;-><init>(II)V
    :try_end_4
    .catch Ljava/util/MissingResourceException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1999
    :try_start_5
    invoke-direct {v1}, Lcom/ibm/icu/text/RuleBasedCollator;->init()V

    const-string v0, "com/ibm/icu/impl/data/icudt48b/coll"

    .line 2000
    sget-object v6, Lcom/ibm/icu/util/ULocale;->ENGLISH:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0, v6}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v6, "UCARules"

    .line 2002
    invoke-virtual {v0, v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->getObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;
    :try_end_5
    .catch Ljava/util/MissingResourceException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_8

    goto :goto_6

    :catch_0
    move-object v5, v0

    goto :goto_4

    :catch_1
    move-object v5, v0

    goto :goto_4

    :catch_2
    move-object v4, v0

    goto :goto_1

    :catch_3
    move-object v4, v0

    goto :goto_3

    :catch_4
    move-object v3, v0

    goto :goto_0

    :catch_5
    move-object v3, v0

    goto :goto_2

    :catch_6
    move-object v2, v0

    move-object v3, v2

    :goto_0
    move-object v4, v3

    :goto_1
    move-object v5, v4

    goto :goto_4

    :catch_7
    move-object v2, v0

    move-object v3, v2

    :goto_2
    move-object v4, v3

    :goto_3
    move-object v5, v4

    :catch_8
    :goto_4
    move-object v0, v1

    goto :goto_5

    :catch_9
    move-object v2, v0

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    :goto_5
    move-object v1, v0

    .line 2010
    :goto_6
    sput-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    .line 2011
    sput-object v2, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    .line 2012
    sput-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->LEADBYTE_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;

    .line 2013
    sput-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONTRACTIONS_:[C

    .line 2014
    sput-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    const/4 v0, 0x1

    .line 2016
    sput-boolean v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_INIT_COMPLETE:Z

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 2036
    invoke-direct {p0}, Lcom/ibm/icu/text/Collator;-><init>()V

    const/4 v0, 0x0

    .line 2414
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    .line 2415
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 2416
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 2418
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    const/4 v0, 0x0

    .line 2419
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    .line 2037
    invoke-static {}, Lcom/ibm/icu/text/RuleBasedCollator;->checkUCA()V

    return-void
.end method

.method constructor <init>(Lcom/ibm/icu/util/ULocale;)V
    .locals 3

    .line 2046
    invoke-direct {p0}, Lcom/ibm/icu/text/Collator;-><init>()V

    const/4 v0, 0x0

    .line 2414
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    .line 2415
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 2416
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 2418
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    const/4 v0, 0x0

    .line 2419
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    .line 2047
    invoke-static {}, Lcom/ibm/icu/text/RuleBasedCollator;->checkUCA()V

    const-string v0, "com/ibm/icu/impl/data/icudt48b/coll"

    .line 2048
    invoke-static {v0, p1}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz v0, :cond_5

    :try_start_0
    const-string v1, "collation"

    .line 2053
    invoke-virtual {p1, v1}, Lcom/ibm/icu/util/ULocale;->getKeywordValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "collations/default"

    .line 2055
    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2061
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "collations/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 2064
    invoke-virtual {v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    .line 2065
    invoke-virtual {p0, v0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V

    const-string v0, "Sequence"

    .line 2067
    invoke-virtual {p1, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    const-string v0, "%%CollationBin"

    .line 2068
    invoke-virtual {p1, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/util/UResourceBundle;->getBinary()Ljava/nio/ByteBuffer;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 2072
    invoke-static {p0, v0}, Lcom/ibm/icu/text/CollatorReader;->initRBC(Lcom/ibm/icu/text/RuleBasedCollator;Ljava/nio/ByteBuffer;)V

    .line 2082
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v1, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/VersionInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCD_version_:Lcom/ibm/icu/util/VersionInfo;

    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v1, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCD_version_:Lcom/ibm/icu/util/VersionInfo;

    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/VersionInfo;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_1
    const-string v0, "%%ReorderCodes"

    .line 2087
    invoke-virtual {p1, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2089
    invoke-virtual {p1}, Lcom/ibm/icu/util/UResourceBundle;->getIntVector()[I

    move-result-object p1

    .line 2090
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->setReorderCodes([I)V

    .line 2091
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultReorderCodes_:[I
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 2096
    :catch_0
    :cond_2
    :try_start_2
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->init()V

    return-void

    .line 2083
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->init(Ljava/lang/String;)V

    return-void

    .line 2099
    :cond_4
    iget-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->init(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_1
    move-exception p1

    .line 2104
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 2108
    :cond_5
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->setWithUCAData()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 212
    invoke-direct {p0}, Lcom/ibm/icu/text/Collator;-><init>()V

    const/4 v0, 0x0

    .line 2414
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    .line 2415
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 2416
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 2418
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    const/4 v0, 0x0

    .line 2419
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    .line 213
    invoke-static {}, Lcom/ibm/icu/text/RuleBasedCollator;->checkUCA()V

    if-eqz p1, :cond_0

    .line 217
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->init(Ljava/lang/String;)V

    return-void

    .line 215
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Collation rules can not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final addLatinOneEntry(CILcom/ibm/icu/text/RuleBasedCollator$shiftValues;)V
    .locals 7

    .line 4232
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4235
    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    and-int/2addr v1, p2

    .line 4236
    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    xor-int/2addr v1, v2

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    and-int/lit16 v1, p2, -0xc1

    int-to-byte v1, v1

    and-int/lit8 v1, v1, 0x3f

    const/4 v2, 0x0

    :goto_0
    ushr-int/lit8 p2, p2, 0x8

    and-int/lit16 v3, p2, 0xff

    ushr-int/lit8 p2, p2, 0x8

    and-int/lit16 v4, p2, 0xff

    ushr-int/lit8 p2, p2, 0x8

    if-eqz p2, :cond_2

    .line 4249
    iget-object v5, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    if-eqz v5, :cond_1

    if-nez v0, :cond_1

    .line 4250
    aget-byte p2, v5, p2

    .line 4252
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aget v5, v0, p1

    iget v6, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    shl-int/2addr p2, v6

    or-int/2addr p2, v5

    aput p2, v0, p1

    .line 4253
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    add-int/lit8 p2, p2, -0x8

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    :cond_2
    if-eqz v4, :cond_4

    .line 4256
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    if-gez p2, :cond_3

    .line 4257
    iget-object p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    const/high16 p3, -0x1000000

    aput p3, p2, p1

    .line 4258
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int v1, v0, p1

    aput p3, p2, v1

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p1

    .line 4259
    aput p3, p2, v0

    return-void

    .line 4262
    :cond_3
    iget-object p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aget v0, p2, p1

    iget v5, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    shl-int/2addr v4, v5

    or-int/2addr v0, v4

    aput v0, p2, p1

    .line 4263
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    add-int/lit8 p2, p2, -0x8

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    :cond_4
    if-eqz v3, :cond_6

    if-eqz v2, :cond_5

    .line 4266
    iget-boolean p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    if-eqz p2, :cond_5

    .line 4267
    iget-object p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int v2, v0, p1

    aget v4, p2, v2

    ushr-int/lit8 v4, v4, 0x8

    aput v4, p2, v2

    add-int/2addr v0, p1

    .line 4268
    aget v2, p2, v0

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v2, v3

    aput v2, p2, v0

    goto :goto_1

    .line 4270
    :cond_5
    iget-object p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int/2addr v0, p1

    aget v2, p2, v0

    iget v4, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    shl-int/2addr v3, v4

    or-int/2addr v2, v3

    aput v2, p2, v0

    .line 4272
    :goto_1
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    add-int/lit8 p2, p2, -0x8

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    :cond_6
    if-eqz v1, :cond_7

    .line 4275
    iget-object p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p1

    aget p1, p2, v0

    iget v2, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    shl-int/2addr v1, v2

    or-int/2addr p1, v1

    aput p1, p2, v0

    .line 4276
    iget p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    add-int/lit8 p1, p1, -0x8

    iput p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    :cond_7
    return-void
.end method

.method private addSpecial(Lcom/ibm/icu/text/RuleBasedCollator$contContext;Ljava/lang/StringBuilder;I)V
    .locals 9

    .line 870
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0xffffff

    and-int/2addr v1, p3

    .line 871
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget v2, v2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    sub-int/2addr v1, v2

    .line 872
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v2, v2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v2, v2, v1

    const/4 v3, 0x2

    const/16 v4, 0xb

    const/4 v5, 0x1

    const/high16 v6, -0x10000000

    if-eq v2, v6, :cond_2

    .line 875
    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v6

    if-ne v6, v3, :cond_0

    invoke-static {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v6

    if-ne v6, v4, :cond_0

    iget-boolean v6, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->addPrefixes:Z

    if-eqz v6, :cond_0

    .line 877
    invoke-direct {p0, p1, p2, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->addSpecial(Lcom/ibm/icu/text/RuleBasedCollator$contContext;Ljava/lang/StringBuilder;I)V

    .line 879
    :cond_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-le v2, v5, :cond_2

    .line 880
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->contractions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_1

    .line 881
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->contractions:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 883
    :cond_1
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_2

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v2

    if-ne v2, v5, :cond_2

    .line 884
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    :cond_2
    add-int/2addr v1, v5

    .line 891
    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v2

    const v6, 0xffff

    const/4 v7, 0x0

    if-ne v2, v4, :cond_7

    iget-boolean v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->addPrefixes:Z

    if-eqz v2, :cond_7

    .line 892
    :goto_0
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object p3, p3, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char p3, p3, v1

    if-eq p3, v6, :cond_c

    .line 893
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    invoke-virtual {v0, v7, p3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 894
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 895
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object p3, p3, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p3, p3, v1

    .line 896
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v2, v2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v2, v2, v1

    invoke-virtual {v0, v7, v2}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 897
    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v2

    if-eq v2, v3, :cond_3

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v2

    if-ne v2, v4, :cond_4

    .line 899
    :cond_3
    invoke-direct {p0, p1, v0, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->addSpecial(Lcom/ibm/icu/text/RuleBasedCollator$contContext;Ljava/lang/StringBuilder;I)V

    goto :goto_1

    .line 901
    :cond_4
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->contractions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_5

    .line 902
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->contractions:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 904
    :cond_5
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_6

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result p3

    if-ne p3, v5, :cond_6

    .line 906
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    :cond_6
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 911
    :cond_7
    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result p3

    if-ne p3, v3, :cond_c

    .line 912
    :goto_2
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object p3, p3, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char p3, p3, v1

    if-eq p3, v6, :cond_c

    .line 913
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    invoke-virtual {v0, v7, p3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 914
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 915
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object p3, p3, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget p3, p3, v1

    .line 916
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v2, v2, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 917
    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v2

    if-eq v2, v3, :cond_8

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v2

    if-ne v2, v4, :cond_9

    .line 919
    :cond_8
    invoke-direct {p0, p1, v0, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->addSpecial(Lcom/ibm/icu/text/RuleBasedCollator$contContext;Ljava/lang/StringBuilder;I)V

    goto :goto_3

    .line 921
    :cond_9
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->contractions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_a

    .line 922
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->contractions:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 924
    :cond_a
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_b

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-static {p3}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result p3

    if-ne p3, v5, :cond_b

    .line 926
    iget-object p3, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    :cond_b
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_c
    return-void
.end method

.method private static final append([BIB)[B
    .locals 1

    .line 3350
    :try_start_0
    aput-byte p2, p0, p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/16 v0, 0x80

    .line 3352
    invoke-static {p0, p1, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->increase([BII)[B

    move-result-object p0

    .line 3353
    aput-byte p2, p0, p1

    :goto_0
    return-object p0
.end method

.method private static final append([III)[I
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 3595
    array-length v1, p0

    if-lt v0, v1, :cond_0

    const/16 v0, 0x200

    .line 3596
    invoke-static {p0, p1, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->increase([III)[I

    move-result-object p0

    .line 3598
    :cond_0
    aput p2, p0, p1

    return-object p0
.end method

.method private buildPermutationTable()V
    .locals 21

    move-object/from16 v0, p0

    .line 3994
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    array-length v3, v1

    if-eqz v3, :cond_17

    array-length v3, v1

    const/16 v4, 0x67

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v6, :cond_0

    aget v1, v1, v5

    if-ne v1, v4, :cond_0

    goto/16 :goto_a

    .line 3999
    :cond_0
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    aget v3, v1, v5

    if-ne v3, v6, :cond_4

    .line 4000
    array-length v1, v1

    if-ne v1, v6, :cond_3

    .line 4004
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultReorderCodes_:[I

    if-eqz v1, :cond_1

    array-length v1, v1

    if-nez v1, :cond_2

    .line 4005
    :cond_1
    iput-object v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    .line 4007
    :cond_2
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultReorderCodes_:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    goto :goto_0

    .line 4001
    :cond_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Illegal collation reorder codes - default reorder code must be the only code in the list."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_0
    const/16 v7, 0x100

    new-array v8, v7, [Z

    new-array v9, v7, [Z

    .line 4022
    iget-object v10, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    if-nez v10, :cond_5

    new-array v10, v7, [B

    .line 4023
    iput-object v10, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    .line 4027
    :cond_5
    iget-object v10, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    array-length v10, v10

    const/4 v11, 0x5

    add-int/2addr v10, v11

    new-array v12, v10, [I

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v11, :cond_6

    add-int/lit16 v14, v13, 0x1000

    .line 4029
    aput v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_6
    const/4 v11, 0x0

    .line 4031
    :goto_2
    iget-object v13, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    array-length v14, v13

    const/16 v15, 0x1006

    if-ge v11, v14, :cond_8

    add-int/lit8 v14, v11, 0x5

    .line 4032
    aget v16, v13, v11

    aput v16, v12, v14

    .line 4033
    aget v14, v13, v11

    const/16 v1, 0x1000

    if-lt v14, v1, :cond_7

    aget v14, v13, v11

    const/16 v3, 0x1005

    if-ge v14, v3, :cond_7

    .line 4034
    aget v3, v13, v11

    sub-int/2addr v3, v1

    aput v15, v12, v3

    :cond_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_8
    const/16 v3, 0xe4

    const/4 v11, 0x0

    const/4 v13, -0x1

    const/4 v14, 0x1

    const/16 v16, 0x3

    :goto_3
    if-ge v11, v10, :cond_12

    if-eqz v14, :cond_9

    const/16 v17, 0x1

    goto :goto_4

    :cond_9
    const/16 v17, -0x1

    :goto_4
    add-int v13, v13, v17

    .line 4048
    aget v1, v12, v13

    if-ne v1, v15, :cond_a

    goto/16 :goto_7

    :cond_a
    if-ne v1, v4, :cond_c

    if-eqz v14, :cond_b

    move v13, v10

    const/4 v14, 0x0

    goto :goto_7

    .line 4055
    :cond_b
    iput-object v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    .line 4056
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Illegal collation reorder codes - two \"from the end\" markers."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4063
    :cond_c
    sget-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->LEADBYTE_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;

    invoke-virtual {v4, v1}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->getLeadBytesForReorderCode(I)[I

    move-result-object v1

    const-string v4, "Illegal reorder codes specified - multiple codes with the same lead byte."

    if-eqz v14, :cond_f

    .line 4065
    array-length v5, v1

    move/from16 v15, v16

    const/4 v7, 0x0

    :goto_5
    if-ge v7, v5, :cond_e

    aget v16, v1, v7

    .line 4067
    aget-boolean v19, v8, v16

    if-nez v19, :cond_d

    .line 4072
    iget-object v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    move/from16 v20, v3

    int-to-byte v3, v15

    aput-byte v3, v2, v16

    .line 4073
    aput-boolean v6, v9, v15

    .line 4074
    aput-boolean v6, v8, v16

    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v7, v7, 0x1

    move/from16 v3, v20

    const/4 v2, 0x0

    goto :goto_5

    .line 4069
    :cond_d
    iput-object v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    .line 4070
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_e
    move/from16 v20, v3

    move/from16 v16, v15

    goto :goto_7

    :cond_f
    move/from16 v20, v3

    .line 4078
    array-length v2, v1

    sub-int/2addr v2, v6

    :goto_6
    if-ltz v2, :cond_11

    .line 4079
    aget v5, v1, v2

    .line 4081
    aget-boolean v7, v8, v5

    if-nez v7, :cond_10

    .line 4087
    iget-object v7, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    int-to-byte v15, v3

    aput-byte v15, v7, v5

    .line 4088
    aput-boolean v6, v9, v3

    .line 4089
    aput-boolean v6, v8, v5

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_6

    :cond_10
    const/4 v2, 0x0

    .line 4083
    iput-object v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    .line 4084
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_11
    :goto_7
    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x0

    const/16 v4, 0x67

    const/4 v5, 0x0

    const/16 v7, 0x100

    const/16 v15, 0x1006

    goto/16 :goto_3

    :cond_12
    const/16 v1, 0x100

    const/4 v5, 0x0

    const/16 v18, 0x0

    :goto_8
    if-ge v5, v1, :cond_16

    .line 4098
    aget-boolean v2, v8, v5

    if-nez v2, :cond_15

    move/from16 v2, v18

    .line 4099
    :goto_9
    aget-boolean v3, v9, v2

    if-eqz v3, :cond_14

    const/16 v3, 0xff

    if-gt v2, v3, :cond_13

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 4101
    :cond_13
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unable to fill collation reordering table slots - no available reordering code."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4105
    :cond_14
    iget-object v3, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    int-to-byte v4, v2

    aput-byte v4, v3, v5

    .line 4106
    aput-boolean v6, v8, v5

    .line 4107
    aput-boolean v6, v9, v2

    move/from16 v18, v2

    :cond_15
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 4114
    :cond_16
    iput-boolean v6, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 4115
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    :cond_17
    :goto_a
    move-object v1, v2

    .line 3995
    iput-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    return-void
.end method

.method private static checkUCA()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/MissingResourceException;
        }
    .end annotation

    .line 2020
    sget-boolean v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_INIT_COMPLETE:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2021
    :cond_0
    new-instance v0, Ljava/util/MissingResourceException;

    const-string v1, "Collator UCA data unavailable"

    const-string v2, ""

    invoke-direct {v0, v1, v2, v2}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private clone(Z)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 240
    invoke-super {p0}, Lcom/ibm/icu/text/Collator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/RuleBasedCollator;

    .line 241
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 242
    iput-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reallocLatinOneCEs_:Z

    .line 243
    new-instance v1, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    invoke-direct {v1, p0, v2}, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$1;)V

    iput-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    .line 249
    :cond_0
    iput-object v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->collationBuffer:Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    if-eqz p1, :cond_1

    .line 250
    new-instance v2, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v2}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    :cond_1
    iput-object v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->frozenLock:Ljava/util/concurrent/locks/Lock;

    return-object v0
.end method

.method private compare(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 3

    .line 1423
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/RuleBasedCollator;->getFirstUnmatchedOffset(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1425
    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    if-eqz v1, :cond_3

    .line 1426
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xff

    if-ge v0, v1, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-gt v1, v2, :cond_1

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-le v1, v2, :cond_2

    .line 1429
    :cond_1
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1

    return p1

    .line 1431
    :cond_2
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->compareUseLatin1(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1

    return p1

    .line 1434
    :cond_3
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1

    return p1
.end method

.method private final compareBySortKeys(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 1

    .line 3368
    iget-object v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilRawCollationKey_:Lcom/ibm/icu/text/RawCollationKey;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->getRawCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;)Lcom/ibm/icu/text/RawCollationKey;

    move-result-object p1

    iput-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilRawCollationKey_:Lcom/ibm/icu/text/RawCollationKey;

    const/4 p1, 0x0

    .line 3370
    invoke-virtual {p0, p2, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getRawCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;)Lcom/ibm/icu/text/RawCollationKey;

    move-result-object p1

    .line 3371
    iget-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilRawCollationKey_:Lcom/ibm/icu/text/RawCollationKey;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/RawCollationKey;->compareTo(Lcom/ibm/icu/text/RawCollationKey;)I

    move-result p1

    return p1
.end method

.method private final compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 16

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    move-object/from16 v10, p4

    .line 2547
    invoke-virtual/range {p4 .. p4}, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->resetBuffers()V

    .line 2549
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v0

    .line 2551
    iget-boolean v1, v7, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    iput-boolean v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare0_:Z

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-lt v0, v11, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 2553
    :goto_0
    iput-boolean v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 2554
    :goto_1
    iput-boolean v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare3_:Z

    const/4 v1, 0x3

    if-lt v0, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 2555
    :goto_2
    iput-boolean v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    const/16 v1, 0xf

    if-ne v0, v1, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    .line 2556
    :goto_3
    iput-boolean v0, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare5_:Z

    .line 2557
    iget-boolean v0, v7, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    if-eqz v0, :cond_4

    iget-boolean v0, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    if-eqz v0, :cond_4

    const/4 v13, 0x1

    goto :goto_4

    :cond_4
    const/4 v13, 0x0

    .line 2558
    :goto_4
    iget-boolean v0, v7, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    if-eqz v0, :cond_5

    iget-boolean v0, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    if-eqz v0, :cond_5

    const/4 v14, 0x1

    goto :goto_5

    :cond_5
    const/4 v14, 0x0

    .line 2559
    :goto_5
    iget-boolean v0, v7, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    if-eqz v0, :cond_6

    iget-boolean v0, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    if-eqz v0, :cond_6

    const/4 v15, 0x1

    goto :goto_6

    :cond_6
    const/4 v15, 0x0

    :goto_6
    if-eqz v15, :cond_7

    if-eqz v14, :cond_7

    .line 2562
    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 2563
    invoke-virtual/range {p2 .. p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 2564
    invoke-direct {v7, v0, v1, v10}, Lcom/ibm/icu/text/RuleBasedCollator;->compareBySortKeys(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v0

    return v0

    .line 2568
    :cond_7
    iget-boolean v0, v7, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    if-eqz v0, :cond_8

    iget v0, v7, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    shl-int/lit8 v0, v0, 0x10

    move v6, v0

    goto :goto_7

    :cond_8
    const/4 v6, 0x0

    .line 2569
    :goto_7
    iput v12, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    .line 2570
    iput v12, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    move-object/from16 v0, p0

    move v1, v15

    move v2, v6

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move v12, v6

    move-object/from16 v6, p4

    .line 2571
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/RuleBasedCollator;->doPrimaryCompare(ZILjava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v0

    .line 2572
    iget v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_9

    iget v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    if-ne v1, v2, :cond_9

    return v0

    .line 2581
    :cond_9
    iget-boolean v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    if-eqz v1, :cond_a

    .line 2582
    invoke-static {v13, v10}, Lcom/ibm/icu/text/RuleBasedCollator;->doSecondaryCompare(ZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    if-eqz v1, :cond_a

    return v1

    .line 2588
    :cond_a
    iget-boolean v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare0_:Z

    if-eqz v1, :cond_b

    .line 2589
    invoke-direct {v7, v10}, Lcom/ibm/icu/text/RuleBasedCollator;->doCaseCompare(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    if-eqz v1, :cond_b

    return v1

    .line 2595
    :cond_b
    iget-boolean v1, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare3_:Z

    if-eqz v1, :cond_c

    .line 2596
    invoke-direct {v7, v10}, Lcom/ibm/icu/text/RuleBasedCollator;->doTertiaryCompare(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    if-eqz v1, :cond_c

    return v1

    :cond_c
    if-eqz v14, :cond_d

    .line 2603
    invoke-direct {v7, v12, v10}, Lcom/ibm/icu/text/RuleBasedCollator;->doQuaternaryCompare(ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v0

    if-eqz v0, :cond_e

    return v0

    :cond_d
    if-eqz v15, :cond_e

    if-eqz v0, :cond_e

    return v0

    .line 2617
    :cond_e
    iget-boolean v0, v10, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare5_:Z

    if-eqz v0, :cond_f

    move-object/from16 v0, p2

    .line 2618
    invoke-static {v8, v0, v9, v11}, Lcom/ibm/icu/text/RuleBasedCollator;->doIdenticalCompare(Ljava/lang/String;Ljava/lang/String;IZ)I

    move-result v0

    return v0

    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method private final compareUseLatin1(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    .line 4501
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v4

    .line 4502
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v5

    .line 4504
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v6

    .line 4517
    iget v7, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    move v10, v3

    move v11, v10

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :cond_0
    :goto_0
    const/16 v15, 0xff

    if-nez v9, :cond_5

    if-ne v10, v4, :cond_1

    const/4 v13, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v9, v10, 0x1

    .line 4528
    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-le v10, v15, :cond_2

    .line 4532
    invoke-direct/range {p0 .. p4}, Lcom/ibm/icu/text/RuleBasedCollator;->compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    return v1

    .line 4534
    :cond_2
    iget-object v15, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aget v10, v15, v10

    .line 4535
    invoke-static {v10}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v15

    if-eqz v15, :cond_4

    .line 4538
    invoke-static {v10}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v15

    const/4 v8, 0x2

    if-ne v15, v8, :cond_3

    .line 4539
    iget-object v8, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iput v9, v8, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    const/4 v8, 0x0

    .line 4540
    invoke-direct {v0, v8, v10, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->getLatinOneContraction(IILjava/lang/String;)I

    move-result v9

    .line 4541
    iget-object v8, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v8, v8, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    move v10, v8

    const/4 v14, 0x1

    goto :goto_1

    :cond_3
    move/from16 v18, v10

    move v10, v9

    move/from16 v9, v18

    .line 4546
    :goto_1
    invoke-static {v9}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 4548
    invoke-direct/range {p0 .. p4}, Lcom/ibm/icu/text/RuleBasedCollator;->compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    return v1

    :cond_4
    move/from16 v18, v10

    move v10, v9

    move/from16 v9, v18

    goto :goto_0

    :cond_5
    :goto_2
    const/high16 v8, -0x1000000

    const/16 v17, -0x1

    if-nez v12, :cond_2f

    if-ne v11, v5, :cond_2a

    if-eqz v13, :cond_29

    const/4 v10, 0x1

    if-lt v6, v10, :cond_1c

    .line 4617
    iget-boolean v10, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    if-nez v10, :cond_11

    move v11, v3

    move v13, v11

    const/4 v10, 0x0

    :goto_3
    if-nez v9, :cond_8

    if-ne v11, v4, :cond_6

    const/4 v10, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v9, v11, 0x1

    .line 4631
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    .line 4632
    iget-object v14, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    add-int/2addr v11, v7

    aget v11, v14, v11

    .line 4633
    invoke-static {v11}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 4634
    iget-object v14, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iput v9, v14, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    const/4 v14, 0x1

    .line 4635
    invoke-direct {v0, v14, v11, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->getLatinOneContraction(IILjava/lang/String;)I

    move-result v9

    .line 4636
    iget-object v11, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v11, v11, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    goto :goto_3

    :cond_7
    move/from16 v18, v11

    move v11, v9

    move/from16 v9, v18

    goto :goto_3

    :cond_8
    :goto_4
    const/4 v14, 0x1

    :goto_5
    if-nez v12, :cond_c

    if-ne v13, v5, :cond_a

    if-eqz v10, :cond_9

    goto/16 :goto_8

    :cond_9
    return v14

    :cond_a
    add-int/lit8 v12, v13, 0x1

    .line 4648
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 4649
    iget-object v15, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    add-int/2addr v13, v7

    aget v13, v15, v13

    .line 4650
    invoke-static {v13}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v15

    if-eqz v15, :cond_b

    .line 4651
    iget-object v15, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iput v12, v15, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    .line 4652
    invoke-direct {v0, v14, v13, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->getLatinOneContraction(IILjava/lang/String;)I

    move-result v12

    .line 4653
    iget-object v13, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v13, v13, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    goto :goto_4

    :cond_b
    move/from16 v18, v13

    move v13, v12

    move/from16 v12, v18

    goto :goto_5

    :cond_c
    if-eqz v10, :cond_d

    return v17

    :cond_d
    if-ne v9, v12, :cond_e

    const/4 v9, 0x0

    const/4 v12, 0x0

    goto :goto_3

    :cond_e
    xor-int v14, v9, v12

    and-int/2addr v14, v8

    if-eqz v14, :cond_10

    ushr-int/lit8 v1, v9, 0x8

    ushr-int/lit8 v2, v12, 0x8

    if-ge v1, v2, :cond_f

    return v17

    :cond_f
    const/4 v1, 0x1

    return v1

    :cond_10
    shl-int/lit8 v9, v9, 0x8

    shl-int/lit8 v12, v12, 0x8

    goto :goto_3

    :cond_11
    if-eqz v14, :cond_12

    .line 4680
    invoke-direct/range {p0 .. p4}, Lcom/ibm/icu/text/RuleBasedCollator;->compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    return v1

    :cond_12
    move v11, v4

    move v13, v5

    const/4 v10, 0x0

    :goto_6
    if-nez v9, :cond_14

    if-ne v11, v3, :cond_13

    const/4 v10, 0x1

    goto :goto_7

    :cond_13
    add-int/lit8 v11, v11, -0x1

    .line 4691
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 4692
    iget-object v14, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    add-int/2addr v9, v7

    aget v9, v14, v9

    goto :goto_6

    :cond_14
    :goto_7
    if-nez v12, :cond_17

    if-ne v13, v3, :cond_16

    if-eqz v10, :cond_15

    goto :goto_8

    :cond_15
    const/4 v9, 0x1

    return v9

    :cond_16
    add-int/lit8 v13, v13, -0x1

    .line 4704
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v12

    .line 4705
    iget-object v14, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    add-int/2addr v12, v7

    aget v12, v14, v12

    goto :goto_7

    :cond_17
    if-eqz v10, :cond_18

    return v17

    :cond_18
    if-ne v9, v12, :cond_19

    const/4 v9, 0x0

    const/4 v12, 0x0

    goto :goto_6

    :cond_19
    xor-int v14, v9, v12

    and-int/2addr v14, v8

    if-eqz v14, :cond_1b

    ushr-int/lit8 v1, v9, 0x8

    ushr-int/lit8 v2, v12, 0x8

    if-ge v1, v2, :cond_1a

    return v17

    :cond_1a
    const/4 v1, 0x1

    return v1

    :cond_1b
    shl-int/lit8 v9, v9, 0x8

    shl-int/lit8 v12, v12, 0x8

    goto :goto_6

    :cond_1c
    :goto_8
    const/4 v10, 0x2

    if-lt v6, v10, :cond_28

    .line 4734
    iget v6, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int/2addr v7, v6

    move v6, v3

    const/4 v10, 0x0

    :goto_9
    if-nez v9, :cond_1f

    if-ne v3, v4, :cond_1d

    const/4 v10, 0x1

    goto :goto_a

    :cond_1d
    add-int/lit8 v9, v3, 0x1

    .line 4745
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 4746
    iget-object v11, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    add-int/2addr v3, v7

    aget v3, v11, v3

    .line 4747
    invoke-static {v3}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v11

    if-eqz v11, :cond_1e

    .line 4748
    iget-object v11, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iput v9, v11, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    const/4 v9, 0x2

    .line 4749
    invoke-direct {v0, v9, v3, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->getLatinOneContraction(IILjava/lang/String;)I

    move-result v3

    .line 4750
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v9, v9, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    :cond_1e
    move/from16 v18, v9

    move v9, v3

    move/from16 v3, v18

    goto :goto_9

    :cond_1f
    :goto_a
    if-nez v12, :cond_23

    if-ne v6, v5, :cond_21

    if-eqz v10, :cond_20

    const/4 v1, 0x0

    return v1

    :cond_20
    const/4 v1, 0x1

    return v1

    :cond_21
    add-int/lit8 v11, v6, 0x1

    .line 4761
    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 4762
    iget-object v12, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    add-int/2addr v6, v7

    aget v12, v12, v6

    .line 4763
    invoke-static {v12}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v6

    if-eqz v6, :cond_22

    .line 4764
    iget-object v6, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iput v11, v6, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    const/4 v6, 0x2

    .line 4765
    invoke-direct {v0, v6, v12, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->getLatinOneContraction(IILjava/lang/String;)I

    move-result v12

    .line 4766
    iget-object v6, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v6, v6, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    goto :goto_a

    :cond_22
    move v6, v11

    goto :goto_a

    :cond_23
    if-eqz v10, :cond_24

    return v17

    :cond_24
    if-ne v9, v12, :cond_25

    const/4 v9, 0x0

    const/4 v12, 0x0

    goto :goto_9

    :cond_25
    xor-int v11, v9, v12

    and-int/2addr v11, v8

    if-eqz v11, :cond_27

    ushr-int/lit8 v1, v9, 0x8

    ushr-int/lit8 v2, v12, 0x8

    if-ge v1, v2, :cond_26

    return v17

    :cond_26
    const/4 v11, 0x1

    return v11

    :cond_27
    const/4 v11, 0x1

    shl-int/lit8 v9, v9, 0x8

    shl-int/lit8 v12, v12, 0x8

    goto :goto_9

    :cond_28
    const/4 v3, 0x0

    return v3

    :cond_29
    const/4 v11, 0x1

    return v11

    :cond_2a
    add-int/lit8 v8, v11, 0x1

    .line 4562
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-le v11, v15, :cond_2b

    .line 4565
    invoke-direct/range {p0 .. p4}, Lcom/ibm/icu/text/RuleBasedCollator;->compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    return v1

    .line 4567
    :cond_2b
    iget-object v12, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aget v12, v12, v11

    .line 4568
    invoke-static {v12}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v11

    if-eqz v11, :cond_2e

    .line 4570
    invoke-static {v12}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v11

    const/4 v15, 0x2

    if-ne v11, v15, :cond_2c

    .line 4571
    iget-object v11, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iput v8, v11, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    const/4 v11, 0x0

    .line 4572
    invoke-direct {v0, v11, v12, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->getLatinOneContraction(IILjava/lang/String;)I

    move-result v8

    .line 4573
    iget-object v12, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v12, v12, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    const/4 v14, 0x1

    goto :goto_b

    :cond_2c
    const/4 v11, 0x0

    move/from16 v18, v12

    move v12, v8

    move/from16 v8, v18

    .line 4576
    :goto_b
    invoke-static {v8}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v16

    if-eqz v16, :cond_2d

    .line 4578
    invoke-direct/range {p0 .. p4}, Lcom/ibm/icu/text/RuleBasedCollator;->compareRegular(Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    return v1

    :cond_2d
    move v11, v12

    const/16 v15, 0xff

    move v12, v8

    goto/16 :goto_2

    :cond_2e
    move v11, v8

    goto/16 :goto_2

    :cond_2f
    const/16 v16, 0x0

    if-eqz v13, :cond_30

    return v17

    :cond_30
    if-ne v9, v12, :cond_31

    const/4 v9, 0x0

    const/4 v12, 0x0

    goto/16 :goto_0

    :cond_31
    xor-int v15, v9, v12

    and-int/2addr v8, v15

    if-eqz v8, :cond_33

    ushr-int/lit8 v1, v9, 0x8

    ushr-int/lit8 v2, v12, 0x8

    if-ge v1, v2, :cond_32

    return v17

    :cond_32
    const/4 v1, 0x1

    return v1

    :cond_33
    shl-int/lit8 v9, v9, 0x8

    shl-int/lit8 v12, v12, 0x8

    goto/16 :goto_0
.end method

.method private static final doCase(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 5

    .line 3196
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3197
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3198
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    array-length v0, v0

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    add-int/2addr v1, v2

    if-gt v0, v1, :cond_0

    .line 3199
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->increase([BII)[B

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3201
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3202
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    return-void
.end method

.method private final doCaseBytes(IZILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 4

    .line 2841
    invoke-direct {p0, p3, p4}, Lcom/ibm/icu/text/RuleBasedCollator;->doCaseShift(ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p3

    if-eqz p2, :cond_3

    if-eqz p1, :cond_3

    and-int/lit16 p1, p1, 0xc0

    int-to-byte p1, p1

    .line 2845
    iget p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v0, 0x19

    const/4 v1, 0x1

    if-ne p2, v0, :cond_1

    if-nez p1, :cond_0

    .line 2847
    iget-object p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    iget p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    sub-int/2addr p2, v1

    aget-byte p4, p1, p2

    add-int/lit8 p3, p3, -0x1

    shl-int v0, v1, p3

    or-int/2addr p4, v0

    int-to-byte p4, p4

    aput-byte p4, p1, p2

    goto :goto_1

    :cond_0
    add-int/lit8 p3, p3, -0x1

    .line 2850
    invoke-direct {p0, p3, p4}, Lcom/ibm/icu/text/RuleBasedCollator;->doCaseShift(ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p2

    .line 2851
    iget-object p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    iget p4, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    sub-int/2addr p4, v1

    aget-byte v0, p3, p4

    shr-int/lit8 p1, p1, 0x6

    and-int/2addr p1, v1

    add-int/lit8 p2, p2, -0x1

    shl-int/2addr p1, p2

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, p3, p4

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 2855
    iget-object p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    sub-int/2addr v0, v1

    aget-byte v2, p2, v0

    add-int/lit8 p3, p3, -0x1

    shl-int v3, v1, p3

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p2, v0

    .line 2857
    invoke-direct {p0, p3, p4}, Lcom/ibm/icu/text/RuleBasedCollator;->doCaseShift(ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p2

    .line 2858
    iget-object p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    iget p4, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    sub-int/2addr p4, v1

    aget-byte v0, p3, p4

    shr-int/lit8 p1, p1, 0x7

    and-int/2addr p1, v1

    add-int/lit8 p2, p2, -0x1

    shl-int/2addr p1, p2

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, p3, p4

    :goto_0
    move p3, p2

    goto :goto_1

    :cond_2
    add-int/lit8 p3, p3, -0x1

    :cond_3
    :goto_1
    return p3
.end method

.method private final doCaseCompare(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    const/4 v3, 0x0

    :goto_1
    and-int/lit8 v4, v3, 0x3f

    const/high16 v5, -0x10000

    const/4 v6, 0x1

    if-nez v4, :cond_3

    .line 3729
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v4, v1, 0x1

    aget v1, v3, v1

    .line 3730
    invoke-static {v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v3

    if-nez v3, :cond_2

    and-int v3, v1, v5

    if-nez v3, :cond_1

    iget-boolean v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    if-ne v3, v6, :cond_2

    :cond_1
    and-int/lit16 v1, v1, 0xff

    .line 3734
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    xor-int/2addr v3, v1

    move v1, v4

    goto :goto_1

    :cond_2
    move v1, v4

    goto :goto_0

    :cond_3
    :goto_2
    const/4 v4, 0x0

    :goto_3
    and-int/lit8 v7, v4, 0x3f

    if-nez v7, :cond_6

    .line 3741
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v7, v2, 0x1

    aget v2, v4, v2

    .line 3742
    invoke-static {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v4

    if-nez v4, :cond_5

    and-int v4, v2, v5

    if-nez v4, :cond_4

    iget-boolean v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    if-ne v4, v6, :cond_5

    :cond_4
    and-int/lit16 v2, v2, 0xff

    .line 3746
    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    xor-int/2addr v4, v2

    move v2, v7

    goto :goto_3

    :cond_5
    move v2, v7

    goto :goto_2

    :cond_6
    and-int/lit16 v3, v3, 0xc0

    and-int/lit16 v4, v4, 0xc0

    const/4 v5, -0x1

    if-ne v3, v4, :cond_9

    .line 3756
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v4, v1, -0x1

    aget v3, v3, v4

    if-ne v3, v5, :cond_8

    .line 3757
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    sub-int/2addr v2, v6

    aget p1, p1, v2

    if-eq p1, v5, :cond_7

    return v5

    :cond_7
    return v0

    .line 3761
    :cond_8
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v4, v2, -0x1

    aget v3, v3, v4

    if-ne v3, v5, :cond_0

    return v6

    .line 3765
    :cond_9
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    sub-int/2addr v1, v6

    aget v0, v0, v1

    if-ne v0, v5, :cond_a

    return v5

    .line 3768
    :cond_a
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    aget p1, p1, v1

    if-ne p1, v5, :cond_b

    return v6

    :cond_b
    if-ge v3, v4, :cond_c

    const/4 v6, -0x1

    :cond_c
    return v6
.end method

.method private final doCaseShift(ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 2

    if-nez p1, :cond_0

    .line 2824
    iget-object p1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    iget v0, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    const/16 v1, -0x80

    invoke-static {p1, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes0_:[B

    .line 2825
    iget p1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount0_:I

    const/4 p1, 0x7

    :cond_0
    return p1
.end method

.method private static final doFrench(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 3084
    :goto_0
    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    const/16 v3, 0x45

    const/4 v4, 0x5

    const/16 v5, 0x40

    if-ge v1, v2, :cond_5

    .line 3085
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    sub-int/2addr v6, v1

    add-int/lit8 v6, v6, -0x1

    aget-byte v2, v2, v6

    if-ne v2, v4, :cond_0

    .line 3088
    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto/16 :goto_4

    .line 3090
    :cond_0
    iget v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-lez v6, :cond_4

    and-int/lit16 v6, v2, 0xff

    if-le v6, v4, :cond_2

    .line 3094
    :goto_1
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-le v3, v5, :cond_1

    .line 3095
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    const/16 v6, 0x46

    invoke-static {v3, v4, v6}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v3

    iput-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3097
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3098
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    sub-int/2addr v3, v5

    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto :goto_1

    .line 3100
    :cond_1
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v5, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    add-int/lit8 v5, v5, -0x1

    rsub-int v5, v5, 0x86

    int-to-byte v5, v5

    invoke-static {v3, v4, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v3

    iput-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3102
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    goto :goto_3

    .line 3104
    :cond_2
    :goto_2
    iget v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-le v6, v5, :cond_3

    .line 3105
    iget-object v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v7, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-static {v6, v7, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v6

    iput-object v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3107
    iget v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 v6, v6, 0x1

    iput v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3108
    iget v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    sub-int/2addr v6, v5

    iput v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto :goto_2

    .line 3110
    :cond_3
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v5, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    add-int/lit8 v6, v6, -0x1

    add-int/2addr v6, v4

    int-to-byte v4, v6

    invoke-static {v3, v5, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v3

    iput-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3112
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3114
    :goto_3
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    .line 3116
    :cond_4
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-static {v3, v4, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v2

    iput-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3117
    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 3120
    :cond_5
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-lez v0, :cond_7

    .line 3121
    :goto_5
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-le v0, v5, :cond_6

    .line 3122
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-static {v0, v1, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3123
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3124
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto :goto_5

    .line 3126
    :cond_6
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    add-int/lit8 v2, v2, -0x1

    add-int/2addr v2, v4

    int-to-byte v2, v2

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3127
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    :cond_7
    return-void
.end method

.method private static final doIdentical(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 4

    .line 3270
    invoke-static {p0}, Lcom/ibm/icu/impl/BOCU;->getCompressionLength(Ljava/lang/String;)I

    move-result v0

    .line 3271
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v1

    iput-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3272
    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/2addr v1, v3

    iput v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3273
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    array-length v1, v1

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/2addr v2, v0

    if-gt v1, v2, :cond_0

    .line 3274
    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/2addr v0, v3

    invoke-static {v1, v2, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->increase([BII)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3276
    :cond_0
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-static {p0, v0, v1}, Lcom/ibm/icu/impl/BOCU;->compress(Ljava/lang/String;[BI)I

    move-result p0

    iput p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    return-void
.end method

.method private static final doIdenticalCompare(Ljava/lang/String;Ljava/lang/String;IZ)I
    .locals 1

    const/4 v0, 0x0

    if-eqz p3, :cond_2

    .line 3917
    sget-object p2, Lcom/ibm/icu/text/Normalizer;->NFD:Lcom/ibm/icu/text/Normalizer$Mode;

    invoke-static {p0, p2, v0}, Lcom/ibm/icu/text/Normalizer;->quickCheck(Ljava/lang/String;Lcom/ibm/icu/text/Normalizer$Mode;I)Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    move-result-object p2

    sget-object p3, Lcom/ibm/icu/text/Normalizer;->YES:Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    if-eq p2, p3, :cond_0

    .line 3918
    invoke-static {p0, v0}, Lcom/ibm/icu/text/Normalizer;->decompose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    .line 3921
    :cond_0
    sget-object p2, Lcom/ibm/icu/text/Normalizer;->NFD:Lcom/ibm/icu/text/Normalizer$Mode;

    invoke-static {p1, p2, v0}, Lcom/ibm/icu/text/Normalizer;->quickCheck(Ljava/lang/String;Lcom/ibm/icu/text/Normalizer$Mode;I)Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    move-result-object p2

    sget-object p3, Lcom/ibm/icu/text/Normalizer;->YES:Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    if-eq p2, p3, :cond_1

    .line 3922
    invoke-static {p1, v0}, Lcom/ibm/icu/text/Normalizer;->decompose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    :cond_1
    const/4 p2, 0x0

    .line 3927
    :cond_2
    invoke-static {p0, p1, p2}, Lcom/ibm/icu/text/RuleBasedCollator;->doStringCompare(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private final doPrimaryBytes(IZZIIILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 3

    ushr-int/lit8 p1, p1, 0x10

    and-int/lit16 v0, p1, 0xff

    ushr-int/lit8 p1, p1, 0x8

    if-eqz p2, :cond_0

    .line 2654
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    if-eqz v1, :cond_0

    .line 2655
    aget-byte v1, v1, p1

    and-int/lit16 v1, v1, 0xff

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    const/4 v2, 0x0

    if-eqz p3, :cond_4

    .line 2660
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    if-lez p1, :cond_2

    .line 2661
    :goto_1
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    if-le p1, p6, :cond_1

    .line 2662
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int p3, p5, p6

    int-to-byte p3, p3

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 2663
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    .line 2664
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    sub-int/2addr p1, p6

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    goto :goto_1

    .line 2666
    :cond_1
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    iget p3, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    add-int/lit8 p3, p3, -0x1

    add-int/2addr p5, p3

    int-to-byte p3, p5

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 2667
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    .line 2668
    iput v2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    :cond_2
    if-eqz v1, :cond_3

    .line 2674
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    int-to-byte p3, v1

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 2675
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    :cond_3
    if-eqz v0, :cond_b

    .line 2678
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    int-to-byte p3, v0

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 2679
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    goto/16 :goto_4

    :cond_4
    if-eqz v1, :cond_b

    if-eqz p2, :cond_a

    if-ne p4, v1, :cond_5

    .line 2690
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v0

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2691
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    goto/16 :goto_4

    :cond_5
    if-eqz p4, :cond_7

    .line 2694
    iget-object p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p3, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    if-le v1, p4, :cond_6

    const/4 p4, -0x1

    goto :goto_2

    :cond_6
    const/4 p4, 0x3

    :goto_2
    invoke-static {p2, p3, p4}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p2

    iput-object p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2696
    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    :cond_7
    if-nez v0, :cond_8

    .line 2700
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v1

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2701
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    :goto_3
    const/4 p4, 0x0

    goto :goto_4

    .line 2703
    :cond_8
    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->isCompressible(I)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2706
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v1

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2707
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 2708
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v0

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2709
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    move p4, v1

    goto :goto_4

    .line 2712
    :cond_9
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v1

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2713
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 2714
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v0

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2715
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    goto :goto_3

    .line 2720
    :cond_a
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v1

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2721
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    if-eqz v0, :cond_b

    .line 2723
    iget-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    int-to-byte p3, v0

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 2725
    iget p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    :cond_b
    :goto_4
    return p4
.end method

.method private final doPrimaryCompare(ZILjava/lang/String;Ljava/lang/String;ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 4

    .line 3394
    iget-object v0, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {v0, p3}, Lcom/ibm/icu/impl/StringUCharacterIterator;->setText(Ljava/lang/String;)V

    .line 3395
    iget-object p3, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v0, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {p3, v0, p5}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Lcom/ibm/icu/text/UCharacterIterator;I)V

    .line 3396
    iget-object p3, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {p3, p4}, Lcom/ibm/icu/impl/StringUCharacterIterator;->setText(Ljava/lang/String;)V

    .line 3397
    iget-object p3, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {p3, p4, p5}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Lcom/ibm/icu/text/UCharacterIterator;I)V

    .line 3400
    iget-boolean p3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    const/4 p4, 0x0

    const/4 p5, -0x1

    const/4 v0, 0x1

    if-nez p3, :cond_8

    const/4 p3, 0x0

    .line 3406
    :cond_0
    :goto_0
    iget-object p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {p2}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p2

    .line 3407
    iget-object p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    iget v1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    invoke-static {p4, v1, p2}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object p4

    iput-object p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    .line 3408
    iget p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    add-int/2addr p4, v0

    iput p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    const/high16 p4, -0x10000

    and-int/2addr p2, p4

    if-eqz p2, :cond_0

    .line 3414
    :cond_1
    iget-object v1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v1

    .line 3415
    iget-object v2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    iget v3, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    invoke-static {v2, v3, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object v2

    iput-object v2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    .line 3416
    iget v2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    add-int/2addr v2, v0

    iput v2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    and-int/2addr v1, p4

    if-eqz v1, :cond_1

    .line 3420
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result p4

    if-nez p4, :cond_2

    iget-object p4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_leadBytePermutationTable_:[B

    if-eqz p4, :cond_2

    shr-int/lit8 v2, p2, 0x18

    add-int/lit16 v2, v2, 0x100

    .line 3421
    rem-int/lit16 v2, v2, 0x100

    aget-byte v2, p4, v2

    shl-int/lit8 v2, v2, 0x18

    const v3, 0xffffff

    and-int/2addr p2, v3

    or-int/2addr p2, v2

    shr-int/lit8 v2, v1, 0x18

    add-int/lit16 v2, v2, 0x100

    .line 3422
    rem-int/lit16 v2, v2, 0x100

    aget-byte p4, p4, v2

    shl-int/lit8 p4, p4, 0x18

    and-int/2addr v1, v3

    or-int/2addr v1, p4

    :cond_2
    if-ne p2, v1, :cond_7

    .line 3429
    iget-object p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    iget p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    sub-int/2addr p4, v0

    aget p2, p2, p4

    if-ne p2, p5, :cond_4

    .line 3430
    iget-object p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    iget p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    sub-int/2addr p2, v0

    aget p1, p1, p2

    if-eq p1, p5, :cond_3

    return p5

    :cond_3
    return p3

    .line 3434
    :cond_4
    iget-object p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    iget p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    sub-int/2addr p4, v0

    aget p2, p2, p4

    if-ne p2, p5, :cond_5

    return v0

    :cond_5
    if-eqz p1, :cond_0

    if-nez p3, :cond_0

    .line 3437
    iget-object p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-boolean p2, p2, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    iget-object p4, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-boolean p4, p4, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    if-eq p2, p4, :cond_0

    .line 3439
    iget-object p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-boolean p2, p2, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    if-eqz p2, :cond_6

    const/4 p3, -0x1

    goto/16 :goto_0

    :cond_6
    const/4 p3, 0x1

    goto/16 :goto_0

    .line 3447
    :cond_7
    invoke-static {p2, v1, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->endPrimaryCompare(IILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1

    return p1

    .line 3454
    :cond_8
    iget-object p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-static {p1, p2, v0, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->getPrimaryShiftedCompareCE(Lcom/ibm/icu/text/CollationElementIterator;IZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1

    .line 3455
    iget-object p3, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-static {p3, p2, p4, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->getPrimaryShiftedCompareCE(Lcom/ibm/icu/text/CollationElementIterator;IZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p3

    if-ne p1, p3, :cond_9

    .line 3457
    iget-object p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    iget p3, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    sub-int/2addr p3, v0

    aget p1, p1, p3

    if-ne p1, p5, :cond_8

    return p4

    .line 3463
    :cond_9
    invoke-static {p1, p3, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->endPrimaryCompare(IILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1

    return p1
.end method

.method private final doQuaternary(IILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 4

    .line 3245
    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    const/4 v1, 0x1

    if-lez v0, :cond_1

    .line 3246
    :goto_0
    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    if-le v0, p2, :cond_0

    .line 3247
    iget-object v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget v2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int v3, p1, p2

    int-to-byte v3, v3

    invoke-static {v0, v2, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 3248
    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/2addr v0, v1

    iput v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    .line 3249
    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    sub-int/2addr v0, p2

    iput v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    goto :goto_0

    .line 3251
    :cond_0
    iget-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    iget v2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    sub-int/2addr v2, v1

    add-int/2addr p1, v2

    int-to-byte p1, p1

    invoke-static {p2, v0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 3252
    iget p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/2addr p1, v1

    iput p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    .line 3254
    :cond_1
    iget-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-static {p1, p2, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3255
    iget p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/2addr p1, v1

    iput p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3256
    iget-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    array-length p1, p1

    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/2addr p2, v0

    if-gt p1, p2, :cond_2

    .line 3257
    iget-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    invoke-static {p1, p2, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->increase([BII)[B

    move-result-object p1

    iput-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3259
    :cond_2
    iget-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    const/4 p2, 0x0

    iget-object v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    invoke-static {p1, p2, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3260
    iget p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/2addr p1, p2

    iput p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    return-void
.end method

.method private final doQuaternaryBytes(ZIIBLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 2929
    iget p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    if-lez p1, :cond_1

    .line 2930
    :goto_0
    iget p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    if-le p1, p3, :cond_0

    .line 2931
    iget-object p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget v0, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int v1, p2, p3

    int-to-byte v1, v1

    invoke-static {p1, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 2932
    iget p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    .line 2933
    iget p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    sub-int/2addr p1, p3

    iput p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    goto :goto_0

    .line 2935
    :cond_0
    iget-object p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget p3, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    iget v0, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    add-int/lit8 v0, v0, -0x1

    add-int/2addr p2, v0

    int-to-byte p2, p2

    invoke-static {p1, p3, p2}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 2936
    iget p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    const/4 p1, 0x0

    .line 2937
    iput p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    .line 2939
    :cond_1
    iget-object p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    iget p2, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    invoke-static {p1, p2, p4}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes4_:[B

    .line 2940
    iget p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount4_:I

    goto :goto_1

    .line 2942
    :cond_2
    iget p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p5, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount4_:I

    :goto_1
    return-void
.end method

.method private final doQuaternaryCompare(ILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :cond_0
    const/high16 v6, -0x10000

    const/4 v7, 0x0

    :goto_0
    if-eqz v7, :cond_d

    .line 3844
    invoke-static {v7}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v8

    if-eqz v8, :cond_1

    if-nez v2, :cond_1

    goto/16 :goto_4

    :cond_1
    ushr-int/lit8 v7, v7, 0x10

    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_9

    .line 3860
    invoke-static {v8}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v9

    if-eqz v9, :cond_2

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    ushr-int/lit8 v6, v8, 0x10

    const/4 v8, -0x1

    if-ne v7, v6, :cond_5

    .line 3878
    iget-object v6, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v7, v3, -0x1

    aget v6, v6, v7

    if-ne v6, v8, :cond_4

    .line 3879
    iget-object p1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    sub-int/2addr v5, v1

    aget p1, p1, v5

    if-eq p1, v8, :cond_3

    return v8

    :cond_3
    return v0

    .line 3883
    :cond_4
    iget-object v6, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v7, v5, -0x1

    aget v6, v6, v7

    if-ne v6, v8, :cond_0

    return v1

    .line 3887
    :cond_5
    iget-object p1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    sub-int/2addr v3, v1

    aget p1, p1, v3

    if-ne p1, v8, :cond_6

    return v8

    .line 3890
    :cond_6
    iget-object p1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    sub-int/2addr v5, v1

    aget p1, p1, v5

    if-ne p1, v8, :cond_7

    return v1

    :cond_7
    if-ge v7, v6, :cond_8

    const/4 v1, -0x1

    :cond_8
    return v1

    .line 3861
    :cond_9
    :goto_2
    iget-object v8, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v9, v5, 0x1

    aget v8, v8, v5

    .line 3862
    invoke-static {v8}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v5

    if-eqz v5, :cond_a

    move v5, v9

    goto :goto_1

    .line 3866
    :cond_a
    invoke-static {v8, p1}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v4

    if-gtz v4, :cond_c

    and-int v4, v8, v6

    if-nez v4, :cond_b

    goto :goto_3

    :cond_b
    move v5, v9

    const/4 v4, 0x1

    goto :goto_1

    :cond_c
    :goto_3
    move v5, v9

    const/4 v4, 0x0

    const/high16 v8, -0x10000

    goto :goto_1

    .line 3845
    :cond_d
    :goto_4
    iget-object v7, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v8, v3, 0x1

    aget v7, v7, v3

    .line 3846
    invoke-static {v7}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v3

    if-eqz v3, :cond_e

    move v3, v8

    goto :goto_0

    .line 3850
    :cond_e
    invoke-static {v7, p1}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v2

    if-gtz v2, :cond_10

    and-int v2, v7, v6

    if-nez v2, :cond_f

    goto :goto_5

    :cond_f
    move v3, v8

    const/4 v2, 0x1

    goto/16 :goto_0

    :cond_10
    :goto_5
    move v3, v8

    const/4 v2, 0x0

    const/high16 v7, -0x10000

    goto/16 :goto_0
.end method

.method private static final doSecondary(ZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 5

    .line 3138
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    const/4 v1, 0x1

    if-lez v0, :cond_1

    .line 3139
    :goto_0
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    const/16 v2, 0x40

    if-le v0, v2, :cond_0

    .line 3140
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    const/16 v4, 0x45

    invoke-static {v0, v3, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 3141
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    .line 3142
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    sub-int/2addr v0, v2

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto :goto_0

    .line 3144
    :cond_0
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    sub-int/2addr v3, v1

    add-int/lit8 v3, v3, 0x5

    int-to-byte v3, v3

    invoke-static {v0, v2, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 3145
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    .line 3148
    :cond_1
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-static {v0, v2, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3149
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    if-eqz p0, :cond_2

    .line 3152
    invoke-static {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->doFrench(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    goto :goto_1

    .line 3154
    :cond_2
    iget-object p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    array-length p0, p0

    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/2addr v0, v1

    if-gt p0, v0, :cond_3

    .line 3155
    iget-object p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    invoke-static {p0, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->increase([BII)[B

    move-result-object p0

    iput-object p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3157
    :cond_3
    iget-object p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    const/4 v0, 0x0

    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    invoke-static {p0, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3158
    iget p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/2addr p0, v0

    iput p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    :goto_1
    return-void
.end method

.method private final doSecondaryBytes(IZZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 3

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    if-eqz p1, :cond_8

    if-nez p3, :cond_5

    const/4 p3, 0x5

    if-ne p1, p3, :cond_0

    if-eqz p2, :cond_0

    .line 2747
    iget p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto/16 :goto_3

    .line 2749
    :cond_0
    iget p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-lez p2, :cond_4

    const/16 p2, 0x40

    if-le p1, p3, :cond_2

    .line 2751
    :goto_0
    iget p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-le p3, p2, :cond_1

    .line 2752
    iget-object p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    const/16 v1, 0x46

    invoke-static {p3, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p3

    iput-object p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 2754
    iget p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    .line 2755
    iget p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    sub-int/2addr p3, p2

    iput p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto :goto_0

    .line 2757
    :cond_1
    iget-object p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    add-int/lit8 v0, v0, -0x1

    rsub-int v0, v0, 0x86

    int-to-byte v0, v0

    invoke-static {p2, p3, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p2

    iput-object p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 2759
    iget p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    goto :goto_2

    .line 2761
    :cond_2
    :goto_1
    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    if-le v0, p2, :cond_3

    .line 2762
    iget-object v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    const/16 v2, 0x45

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 2764
    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    .line 2765
    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    sub-int/2addr v0, p2

    iput v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    goto :goto_1

    .line 2767
    :cond_3
    iget-object p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    iget v1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v1, p3

    int-to-byte p3, v1

    invoke-static {p2, v0, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p2

    iput-object p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 2769
    iget p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    :goto_2
    const/4 p2, 0x0

    .line 2771
    iput p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount2_:I

    .line 2773
    :cond_4
    iget-object p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    int-to-byte p1, p1

    invoke-static {p2, p3, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 2774
    iget p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    goto :goto_3

    .line 2777
    :cond_5
    iget-object p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    int-to-byte p1, p1

    invoke-static {p3, v0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    .line 2778
    iget p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    const/4 p1, -0x1

    if-eqz p2, :cond_6

    .line 2785
    iget p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    if-eq p2, p1, :cond_8

    .line 2788
    iget-object p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget p3, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    iget v0, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchEnd_:I

    invoke-static {p2, p3, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->reverseBuffer([BII)V

    .line 2789
    iput p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    goto :goto_3

    .line 2792
    :cond_6
    iget p2, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    if-ne p2, p1, :cond_7

    .line 2793
    iget p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 p1, p1, -0x2

    iput p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    .line 2795
    :cond_7
    iget p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount2_:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p4, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchEnd_:I

    :cond_8
    :goto_3
    return-void
.end method

.method private static final doSecondaryCompare(ZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 8

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-nez p0, :cond_8

    const/4 p0, 0x0

    const/4 v3, 0x0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const v5, 0xff00

    if-nez v4, :cond_1

    .line 3617
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v6, p0, 0x1

    aget p0, v4, p0

    and-int v4, p0, v5

    move p0, v6

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_1
    if-nez v6, :cond_2

    .line 3621
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v7, v3, 0x1

    aget v3, v6, v3

    and-int v6, v3, v5

    move v3, v7

    goto :goto_1

    :cond_2
    if-ne v4, v6, :cond_4

    .line 3625
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v5, p0, -0x1

    aget v4, v4, v5

    if-ne v4, v1, :cond_3

    .line 3626
    iget-object p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    sub-int/2addr v3, v2

    aget p0, p0, v3

    if-eq p0, v1, :cond_b

    return v1

    .line 3630
    :cond_3
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v5, v3, -0x1

    aget v4, v4, v5

    if-ne v4, v1, :cond_0

    return v2

    .line 3634
    :cond_4
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    sub-int/2addr p0, v2

    aget p0, v0, p0

    if-ne p0, v1, :cond_5

    return v1

    .line 3637
    :cond_5
    iget-object p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    sub-int/2addr v3, v2

    aget p0, p0, v3

    if-ne p0, v1, :cond_6

    return v2

    :cond_6
    if-ge v4, v6, :cond_7

    goto :goto_2

    :cond_7
    const/4 v1, 0x1

    :goto_2
    return v1

    .line 3644
    :cond_8
    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilContOffset_:I

    .line 3645
    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilContOffset_:I

    .line 3646
    iget p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    add-int/lit8 p0, p0, -0x2

    iput p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilOffset_:I

    .line 3647
    iget p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    add-int/lit8 p0, p0, -0x2

    iput p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilOffset_:I

    .line 3649
    :cond_9
    invoke-static {v2, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getSecondaryFrenchCE(ZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p0

    .line 3650
    invoke-static {v0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getSecondaryFrenchCE(ZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v3

    if-ne p0, v3, :cond_c

    .line 3652
    iget p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilOffset_:I

    if-gez p0, :cond_a

    iget p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilOffset_:I

    if-ltz p0, :cond_b

    :cond_a
    iget p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilOffset_:I

    if-ltz p0, :cond_9

    iget-object p0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilOffset_:I

    aget p0, p0, v3

    if-ne p0, v1, :cond_9

    :cond_b
    return v0

    :cond_c
    if-ge p0, v3, :cond_d

    goto :goto_3

    :cond_d
    const/4 v1, 0x1

    :goto_3
    return v1
.end method

.method private static final doStringCompare(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 7

    .line 3946
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 3947
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 3948
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge p2, v2, :cond_1

    .line 3950
    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int/lit8 v5, p2, 0x1

    .line 3951
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    move v6, v5

    move v5, p2

    if-eq v4, p2, :cond_0

    move p2, v6

    goto :goto_1

    :cond_0
    move p2, v6

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, -0x1

    const/4 p1, 0x1

    if-ne v4, v5, :cond_4

    if-ne p2, v2, :cond_4

    if-le v0, v2, :cond_2

    return p1

    :cond_2
    if-le v1, v2, :cond_3

    return p0

    :cond_3
    return v3

    :cond_4
    const p2, 0xd800

    if-lt v4, p2, :cond_5

    if-lt v5, p2, :cond_5

    .line 3969
    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->fixupUTF16(C)C

    move-result v4

    .line 3970
    invoke-static {v5}, Lcom/ibm/icu/text/RuleBasedCollator;->fixupUTF16(C)C

    move-result v5

    :cond_5
    if-ge v4, v5, :cond_6

    goto :goto_2

    :cond_6
    const/4 p0, 0x1

    :goto_2
    return p0
.end method

.method private final doTertiary(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 5

    .line 3211
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    const/4 v1, 0x1

    if-lez v0, :cond_3

    .line 3212
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    const/4 v2, 0x5

    if-eq v0, v2, :cond_1

    .line 3213
    :goto_0
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    if-lt v0, v2, :cond_0

    .line 3214
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    sub-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-static {v0, v2, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 3215
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    .line 3216
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    sub-int/2addr v0, v2

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    goto :goto_0

    .line 3218
    :cond_0
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    iget v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    sub-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-static {v0, v2, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 3219
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    goto :goto_2

    .line 3221
    :cond_1
    :goto_1
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    if-le v0, v2, :cond_2

    .line 3222
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    add-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-static {v0, v2, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 3223
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    .line 3224
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    sub-int/2addr v0, v2

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    goto :goto_1

    .line 3226
    :cond_2
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    iget v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    sub-int/2addr v4, v1

    add-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-static {v0, v2, v3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 3227
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    .line 3230
    :cond_3
    :goto_2
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-static {v0, v2, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3231
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3232
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    array-length v0, v0

    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/2addr v1, v2

    if-gt v0, v1, :cond_4

    .line 3233
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->increase([BII)[B

    move-result-object v0

    iput-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3235
    :cond_4
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    const/4 v1, 0x0

    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3236
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    return-void
.end method

.method private final doTertiaryBytes(IZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 3

    if-eqz p1, :cond_7

    .line 2879
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    .line 2880
    iget p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    goto/16 :goto_4

    .line 2882
    :cond_0
    iget p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    and-int/lit16 v0, p2, 0xff

    if-le p1, v0, :cond_1

    const/4 v1, 0x5

    if-ne p2, v1, :cond_1

    .line 2884
    iget p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    add-int/2addr p1, p2

    goto :goto_0

    :cond_1
    if-gt p1, v0, :cond_2

    .line 2885
    iget p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    const/16 v1, 0xc5

    if-ne p2, v1, :cond_2

    .line 2886
    iget p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    sub-int/2addr p1, p2

    .line 2888
    :cond_2
    :goto_0
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    if-lez p2, :cond_6

    if-le p1, v0, :cond_4

    .line 2890
    :goto_1
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    if-le p2, v0, :cond_3

    .line 2891
    iget-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    sub-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-static {p2, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p2

    iput-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 2892
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    .line 2893
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    sub-int/2addr p2, v0

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    goto :goto_1

    .line 2895
    :cond_3
    iget-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    iget v2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-static {p2, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p2

    iput-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 2897
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    goto :goto_3

    .line 2899
    :cond_4
    :goto_2
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    if-le p2, v0, :cond_5

    .line 2900
    iget-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    add-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-static {p2, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p2

    iput-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 2902
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    .line 2903
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    sub-int/2addr p2, v0

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    goto :goto_2

    .line 2905
    :cond_5
    iget-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    iget v2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    add-int/lit8 v2, v2, -0x1

    add-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-static {p2, v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p2

    iput-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 2907
    iget p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    :goto_3
    const/4 p2, 0x0

    .line 2909
    iput p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCount3_:I

    .line 2911
    :cond_6
    iget-object p2, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    int-to-byte p1, p1

    invoke-static {p2, v0, p1}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes3_:[B

    .line 2912
    iget p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount3_:I

    :cond_7
    :goto_4
    return-void
.end method

.method private final doTertiaryCompare(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    and-int/lit8 v4, v3, 0x3f

    if-nez v4, :cond_2

    .line 3790
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v4, v1, 0x1

    aget v1, v3, v1

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    and-int/2addr v1, v3

    .line 3791
    invoke-static {v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 3792
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    xor-int/2addr v3, v1

    goto :goto_1

    :cond_1
    and-int/lit8 v3, v1, 0x3f

    :goto_1
    move v1, v4

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_2
    and-int/lit8 v5, v4, 0x3f

    if-nez v5, :cond_4

    .line 3799
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v5, v2, 0x1

    aget v2, v4, v2

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    and-int/2addr v2, v4

    .line 3800
    invoke-static {v2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v4

    if-nez v4, :cond_3

    .line 3801
    iget v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    xor-int/2addr v4, v2

    goto :goto_3

    :cond_3
    and-int/lit8 v4, v2, 0x3f

    :goto_3
    move v2, v5

    goto :goto_2

    :cond_4
    const/4 v5, -0x1

    const/4 v6, 0x1

    if-ne v3, v4, :cond_7

    .line 3808
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    add-int/lit8 v4, v1, -0x1

    aget v3, v3, v4

    if-ne v3, v5, :cond_6

    .line 3809
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    sub-int/2addr v2, v6

    aget p1, p1, v2

    if-eq p1, v5, :cond_5

    return v5

    :cond_5
    return v0

    .line 3813
    :cond_6
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    add-int/lit8 v4, v2, -0x1

    aget v3, v3, v4

    if-ne v3, v5, :cond_0

    return v6

    .line 3817
    :cond_7
    iget-object v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    sub-int/2addr v1, v6

    aget v0, v0, v1

    if-ne v0, v5, :cond_8

    return v5

    .line 3820
    :cond_8
    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    sub-int/2addr v2, v6

    aget p1, p1, v2

    if-ne p1, v5, :cond_9

    return v6

    :cond_9
    if-ge v3, v4, :cond_a

    goto :goto_4

    :cond_a
    const/4 v5, 0x1

    :goto_4
    return v5
.end method

.method private static final endPrimaryCompare(IILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 6

    .line 3482
    iget-object v0, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    iget v1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 3483
    :goto_0
    iget-object v4, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    iget v5, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    sub-int/2addr v5, v2

    aget v4, v4, v5

    if-ne v4, v3, :cond_1

    const/4 v1, 0x1

    .line 3484
    :cond_1
    iput v3, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    .line 3485
    iput v3, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    if-eqz v0, :cond_2

    return v3

    :cond_2
    if-eqz v1, :cond_3

    return v2

    :cond_3
    ushr-int/lit8 p0, p0, 0x10

    ushr-int/lit8 p1, p1, 0x10

    if-ge p0, p1, :cond_4

    return v3

    :cond_4
    return v2
.end method

.method private static final fixupUTF16(C)C
    .locals 1

    const v0, 0xe000

    if-lt p0, v0, :cond_0

    add-int/lit16 p0, p0, -0x800

    goto :goto_0

    :cond_0
    add-int/lit16 p0, p0, 0x2000

    :goto_0
    int-to-char p0, p0

    return p0
.end method

.method private final getCollationBuffer()Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;
    .locals 2

    .line 4838
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4839
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->frozenLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 4841
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->collationBuffer:Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    if-nez v0, :cond_1

    .line 4842
    new-instance v0, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$1;)V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->collationBuffer:Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    goto :goto_0

    .line 4844
    :cond_1
    invoke-virtual {v0}, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->resetBuffers()V

    .line 4846
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->collationBuffer:Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    return-object v0
.end method

.method private getCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)Lcom/ibm/icu/text/CollationKey;
    .locals 1

    .line 1044
    iget-object v0, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilRawCollationKey_:Lcom/ibm/icu/text/RawCollationKey;

    invoke-direct {p0, p1, v0, p2}, Lcom/ibm/icu/text/RuleBasedCollator;->getRawCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)Lcom/ibm/icu/text/RawCollationKey;

    move-result-object v0

    iput-object v0, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilRawCollationKey_:Lcom/ibm/icu/text/RawCollationKey;

    .line 1045
    new-instance v0, Lcom/ibm/icu/text/CollationKey;

    iget-object p2, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilRawCollationKey_:Lcom/ibm/icu/text/RawCollationKey;

    invoke-direct {v0, p1, p2}, Lcom/ibm/icu/text/CollationKey;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;)V

    return-object v0
.end method

.method public static getEquivalentReorderCodes(I)[I
    .locals 8

    .line 1251
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1252
    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->LEADBYTE_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;

    invoke-virtual {v1, p0}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->getLeadBytesForReorderCode(I)[I

    move-result-object p0

    .line 1253
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, p0, v3

    .line 1254
    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->LEADBYTE_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;

    invoke-virtual {v5, v4}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->getReorderCodesForLeadByte(I)[I

    move-result-object v4

    .line 1255
    array-length v5, v4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_0

    aget v7, v4, v6

    .line 1256
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1259
    :cond_1
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p0

    new-array p0, p0, [I

    .line 1261
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v3, v2, 0x1

    .line 1262
    aput v1, p0, v2

    move v2, v3

    goto :goto_2

    :cond_2
    return-object p0
.end method

.method private final getFirstUnmatchedOffset(Ljava/lang/String;Ljava/lang/String;)I
    .locals 7

    .line 3291
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 3292
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v0

    :goto_0
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v4, :cond_1

    .line 3297
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v5, v6, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    if-lez v3, :cond_7

    if-ge v3, v4, :cond_2

    .line 3308
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 3309
    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, -0x1

    .line 3311
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 3312
    invoke-virtual {p0, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result v5

    if-eqz v5, :cond_3

    move v0, v4

    move v2, v0

    goto :goto_2

    :cond_3
    if-ne v0, v1, :cond_4

    return v3

    :cond_4
    if-ge v0, v1, :cond_5

    .line 3317
    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    move v0, v4

    goto :goto_2

    .line 3319
    :cond_5
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 3322
    :goto_2
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result p2

    if-nez p2, :cond_6

    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result p2

    if-eqz p2, :cond_7

    :cond_6
    add-int/lit8 v3, v3, -0x1

    if-lez v3, :cond_7

    .line 3331
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-virtual {p0, p2}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result p2

    if-nez p2, :cond_6

    :cond_7
    return v3
.end method

.method private getLatinOneContraction(IILjava/lang/String;)I
    .locals 7

    .line 4449
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    and-int/lit16 v1, p2, 0xfff

    .line 4451
    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    sub-int/2addr v1, v2

    const v2, 0xfff000

    and-int/2addr p2, v2

    ushr-int/lit8 p2, p2, 0xc

    const/4 v2, 0x1

    const/4 v3, 0x1

    .line 4462
    :goto_0
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v4, v4, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    if-ne v4, v0, :cond_0

    .line 4463
    iget-object p3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    mul-int p1, p1, v0

    add-int/2addr p1, p2

    aget p1, p3, p1

    return p1

    .line 4465
    :cond_0
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v4, v4, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 4469
    :goto_1
    iget-object v5, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    add-int v6, v1, v3

    aget-char v5, v5, v6

    if-le v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    if-ne v4, v5, :cond_2

    .line 4475
    iget-object p3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    add-int/2addr v0, v2

    iput v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    .line 4476
    iget-object p3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    mul-int p1, p1, v0

    add-int/2addr p1, p2

    add-int/2addr p1, v3

    aget p1, p3, p1

    return p1

    :cond_2
    const/16 v5, 0xff

    if-le v4, v5, :cond_3

    const/high16 p1, -0x1000000

    return p1

    .line 4482
    :cond_3
    iget-object v5, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v5, v4}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v4

    if-nez v4, :cond_4

    .line 4484
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    iget v5, v4, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    add-int/2addr v5, v2

    iput v5, v4, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;->index:I

    goto :goto_0

    .line 4488
    :cond_4
    iget-object p3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    mul-int p1, p1, v0

    add-int/2addr p1, p2

    aget p1, p3, p1

    return p1
.end method

.method private static final getPrimaryShiftedCompareCE(Lcom/ibm/icu/text/CollationElementIterator;IZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 8

    .line 3514
    iget-object v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    .line 3515
    iget v1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p2, :cond_0

    .line 3517
    iget-object v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    .line 3518
    iget v1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    :cond_0
    :goto_0
    const/4 v4, 0x0

    .line 3521
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v5

    const/4 v6, -0x1

    const/high16 v7, -0x10000

    if-ne v5, v6, :cond_2

    .line 3523
    invoke-static {v0, v1, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object p0

    :goto_2
    add-int/2addr v1, v3

    goto :goto_4

    :cond_2
    if-eqz v5, :cond_1

    if-eqz v4, :cond_3

    and-int v6, v5, v7

    if-nez v6, :cond_3

    goto :goto_1

    .line 3531
    :cond_3
    invoke-static {v5}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v6

    if-eqz v6, :cond_6

    and-int v6, v5, v7

    if-eqz v6, :cond_5

    if-eqz v4, :cond_4

    or-int/lit16 v5, v6, 0xc0

    .line 3537
    invoke-static {v0, v1, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object v0

    goto :goto_3

    .line 3541
    :cond_4
    invoke-static {v0, v1, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object p0

    goto :goto_2

    :cond_5
    if-nez v4, :cond_1

    .line 3547
    invoke-static {v0, v1, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object v0

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    and-int v4, v5, v7

    .line 3552
    invoke-static {v4, p1}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result v6

    if-lez v6, :cond_8

    .line 3553
    invoke-static {v0, v1, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object p0

    goto :goto_2

    :goto_4
    if-eqz p2, :cond_7

    .line 3573
    iput-object p0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    .line 3574
    iput v1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBufferSize_:I

    goto :goto_5

    .line 3576
    :cond_7
    iput-object p0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    .line 3577
    iput v1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBufferSize_:I

    :goto_5
    and-int p0, v5, v7

    return p0

    :cond_8
    if-eqz v4, :cond_9

    .line 3560
    invoke-static {v0, v1, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x1

    goto :goto_1

    .line 3564
    :cond_9
    invoke-static {v0, v1, v5}, Lcom/ibm/icu/text/RuleBasedCollator;->append([III)[I

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private getRawCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)Lcom/ibm/icu/text/RawCollationKey;
    .locals 11

    .line 1076
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v0

    .line 1077
    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    iput-boolean v1, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare0_:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 1079
    :goto_0
    iput-boolean v3, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    const/4 v3, 0x2

    if-lt v0, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 1080
    :goto_1
    iput-boolean v3, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare3_:Z

    const/4 v3, 0x3

    if-lt v0, v3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 1081
    :goto_2
    iput-boolean v3, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    const/16 v3, 0xf

    if-ne v0, v3, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    .line 1082
    :goto_3
    iput-boolean v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare5_:Z

    .line 1084
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    .line 1088
    :goto_4
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    ushr-int/lit8 v3, v3, 0x8

    add-int/2addr v3, v1

    and-int/lit16 v1, v3, 0xff

    .line 1090
    iget-boolean v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    if-eqz v3, :cond_5

    iget-boolean v3, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    if-eqz v3, :cond_5

    int-to-byte v3, v1

    add-int/lit8 v1, v1, 0x1

    move v6, v3

    goto :goto_5

    :cond_5
    const/4 v6, 0x0

    :goto_5
    rsub-int v10, v1, 0xff

    .line 1098
    iget-boolean v3, p3, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare5_:Z

    if-eqz v3, :cond_6

    sget-object v3, Lcom/ibm/icu/text/Normalizer;->NFD:Lcom/ibm/icu/text/Normalizer$Mode;

    invoke-static {p1, v3, v2}, Lcom/ibm/icu/text/Normalizer;->quickCheck(Ljava/lang/String;Lcom/ibm/icu/text/Normalizer$Mode;I)Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    move-result-object v3

    sget-object v4, Lcom/ibm/icu/text/Normalizer;->YES:Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    if-eq v3, v4, :cond_6

    .line 1102
    invoke-static {p1, v2}, Lcom/ibm/icu/text/Normalizer;->decompose(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    .line 1103
    :cond_6
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v3

    const/16 v4, 0x10

    if-eq v3, v4, :cond_7

    sget-object v3, Lcom/ibm/icu/text/Normalizer;->FCD:Lcom/ibm/icu/text/Normalizer$Mode;

    invoke-static {p1, v3, v2}, Lcom/ibm/icu/text/Normalizer;->quickCheck(Ljava/lang/String;Lcom/ibm/icu/text/Normalizer$Mode;I)Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    move-result-object v2

    sget-object v3, Lcom/ibm/icu/text/Normalizer;->YES:Lcom/ibm/icu/text/Normalizer$QuickCheckResult;

    if-eq v2, v3, :cond_7

    .line 1107
    sget-object v2, Lcom/ibm/icu/text/Normalizer;->FCD:Lcom/ibm/icu/text/Normalizer$Mode;

    invoke-static {p1, v2}, Lcom/ibm/icu/text/Normalizer;->normalize(Ljava/lang/String;Lcom/ibm/icu/text/Normalizer$Mode;)Ljava/lang/String;

    move-result-object p1

    :cond_7
    :goto_6
    move-object v3, p0

    move-object v4, p1

    move v5, v0

    move v7, v1

    move v8, v10

    move-object v9, p3

    .line 1109
    invoke-direct/range {v3 .. v9}, Lcom/ibm/icu/text/RuleBasedCollator;->getSortKeyBytes(Ljava/lang/String;ZBIILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    if-nez p2, :cond_8

    .line 1111
    new-instance p2, Lcom/ibm/icu/text/RawCollationKey;

    invoke-direct {p2}, Lcom/ibm/icu/text/RawCollationKey;-><init>()V

    :cond_8
    move-object v3, p0

    move-object v4, p1

    move v5, v0

    move v6, v1

    move v7, v10

    move-object v8, p2

    move-object v9, p3

    .line 1113
    invoke-direct/range {v3 .. v9}, Lcom/ibm/icu/text/RuleBasedCollator;->getSortKey(Ljava/lang/String;ZIILcom/ibm/icu/text/RawCollationKey;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    return-object p2
.end method

.method private static final getSecondaryFrenchCE(ZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 7

    .line 3673
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilOffset_:I

    .line 3674
    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilContOffset_:I

    .line 3675
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilCEBuffer_:[I

    const/4 v3, 0x0

    if-nez p0, :cond_0

    .line 3677
    iget v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilOffset_:I

    .line 3678
    iget v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilContOffset_:I

    .line 3679
    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilCEBuffer_:[I

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-nez v4, :cond_5

    if-ltz v0, :cond_5

    if-nez v1, :cond_3

    .line 3684
    aget v4, v2, v0

    :goto_1
    add-int/lit8 v5, v0, -0x1

    .line 3685
    aget v0, v2, v0

    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v5

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v5, 0x1

    .line 3689
    aget v0, v2, v0

    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v0

    if-eqz v0, :cond_2

    add-int/lit8 v0, v5, 0x2

    move v1, v5

    goto :goto_2

    :cond_2
    move v0, v5

    goto :goto_2

    :cond_3
    add-int/lit8 v4, v0, 0x1

    .line 3695
    aget v0, v2, v0

    .line 3696
    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v5

    if-nez v5, :cond_4

    move v4, v0

    move v0, v1

    const/4 v1, 0x0

    goto :goto_0

    :cond_4
    move v6, v4

    move v4, v0

    move v0, v6

    :goto_2
    const v5, 0xff00

    and-int/2addr v4, v5

    goto :goto_0

    :cond_5
    if-eqz p0, :cond_6

    .line 3707
    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilOffset_:I

    .line 3708
    iput v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilContOffset_:I

    goto :goto_3

    .line 3710
    :cond_6
    iput v0, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilOffset_:I

    .line 3711
    iput v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_tgtUtilContOffset_:I

    :goto_3
    return v4
.end method

.method private final getSortKey(Ljava/lang/String;ZIILcom/ibm/icu/text/RawCollationKey;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 1

    .line 3056
    iget-boolean v0, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    if-eqz v0, :cond_0

    .line 3057
    invoke-static {p2, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->doSecondary(ZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    .line 3060
    :cond_0
    iget-boolean p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare0_:Z

    if-eqz p2, :cond_1

    .line 3061
    invoke-static {p6}, Lcom/ibm/icu/text/RuleBasedCollator;->doCase(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    .line 3063
    :cond_1
    iget-boolean p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare3_:Z

    if-eqz p2, :cond_2

    .line 3064
    invoke-direct {p0, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->doTertiary(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    .line 3065
    iget-boolean p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    if-eqz p2, :cond_2

    .line 3066
    invoke-direct {p0, p3, p4, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->doQuaternary(IILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    .line 3067
    iget-boolean p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare5_:Z

    if-eqz p2, :cond_2

    .line 3068
    invoke-static {p1, p6}, Lcom/ibm/icu/text/RuleBasedCollator;->doIdentical(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    .line 3073
    :cond_2
    iget-object p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/ibm/icu/text/RuleBasedCollator;->append([BIB)[B

    move-result-object p1

    iput-object p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    .line 3074
    iget p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    .line 3076
    iget-object p1, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes1_:[B

    iget p2, p6, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytesCount1_:I

    invoke-virtual {p5, p1, p3, p2}, Lcom/ibm/icu/text/RawCollationKey;->set([BII)Lcom/ibm/icu/util/ByteArrayWrapper;

    return-void
.end method

.method private final getSortKeyBytes(Ljava/lang/String;ZBIILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 18

    move-object/from16 v8, p0

    move-object/from16 v9, p6

    .line 2960
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v10

    const/16 v0, 0x10

    .line 2962
    invoke-virtual {v8, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->internalSetDecomposition(I)V

    .line 2963
    iget-object v0, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/StringUCharacterIterator;->setText(Ljava/lang/String;)V

    .line 2964
    iget-object v0, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-object v1, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilIter_:Lcom/ibm/icu/impl/StringUCharacterIterator;

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Lcom/ibm/icu/text/UCharacterIterator;)V

    const/4 v11, -0x1

    .line 2965
    iput v11, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    .line 2966
    iput v11, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchEnd_:I

    const/4 v12, 0x0

    const/4 v0, 0x0

    const/4 v4, 0x0

    const/4 v13, 0x0

    .line 2975
    :goto_0
    iget-object v1, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v14

    if-ne v14, v11, :cond_1

    .line 3035
    invoke-virtual {v8, v10}, Lcom/ibm/icu/text/RuleBasedCollator;->internalSetDecomposition(I)V

    .line 3036
    iget v0, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    if-eq v0, v11, :cond_0

    .line 3038
    iget-object v0, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilBytes2_:[B

    iget v1, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchStart_:I

    iget v2, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilFrenchEnd_:I

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/RuleBasedCollator;->reverseBuffer([BII)V

    :cond_0
    return-void

    :cond_1
    if-nez v14, :cond_2

    goto :goto_0

    .line 2984
    :cond_2
    invoke-static {v14}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/lit8 v15, v1, 0x1

    const/high16 v1, -0x10000

    and-int/2addr v1, v14

    if-nez v1, :cond_3

    const/16 v16, 0x1

    goto :goto_1

    :cond_3
    const/16 v16, 0x0

    :goto_1
    ushr-int/lit8 v1, v14, 0x10

    .line 2989
    iget v3, v8, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    if-gt v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    .line 2990
    :goto_2
    iget-boolean v3, v8, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    if-eqz v3, :cond_6

    if-eqz v15, :cond_5

    if-eqz v1, :cond_5

    if-eqz v16, :cond_7

    :cond_5
    if-nez v15, :cond_6

    if-nez v0, :cond_7

    :cond_6
    if-eqz v0, :cond_8

    if-eqz v16, :cond_8

    :cond_7
    const/16 v17, 0x1

    goto :goto_3

    :cond_8
    const/16 v17, 0x0

    :goto_3
    if-eqz v17, :cond_9

    if-eqz v16, :cond_9

    goto :goto_5

    :cond_9
    move-object/from16 v0, p0

    move v1, v14

    move v2, v15

    move/from16 v3, v17

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    .line 3001
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/RuleBasedCollator;->doPrimaryBytes(IZZIIILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v6

    if-eqz v17, :cond_b

    :cond_a
    :goto_4
    move v4, v6

    :goto_5
    move/from16 v0, v17

    goto :goto_0

    .line 3006
    :cond_b
    iget-boolean v0, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    move/from16 v7, p2

    if-eqz v0, :cond_c

    .line 3007
    invoke-direct {v8, v14, v15, v7, v9}, Lcom/ibm/icu/text/RuleBasedCollator;->doSecondaryBytes(IZZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    :cond_c
    and-int/lit16 v0, v14, 0xff

    if-nez v15, :cond_d

    and-int/lit16 v0, v14, -0xc1

    .line 3015
    :cond_d
    iget-boolean v1, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare0_:Z

    if-eqz v1, :cond_f

    if-eqz v16, :cond_e

    iget-boolean v1, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare2_:Z

    if-eqz v1, :cond_f

    .line 3019
    :cond_e
    invoke-direct {v8, v0, v15, v13, v9}, Lcom/ibm/icu/text/RuleBasedCollator;->doCaseBytes(IZILcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result v1

    move v13, v1

    goto :goto_6

    :cond_f
    if-eqz v15, :cond_10

    .line 3021
    iget v1, v8, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    xor-int/2addr v0, v1

    .line 3024
    :cond_10
    :goto_6
    iget v1, v8, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    and-int/2addr v0, v1

    .line 3026
    iget-boolean v1, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare3_:Z

    if-eqz v1, :cond_11

    .line 3027
    invoke-direct {v8, v0, v15, v9}, Lcom/ibm/icu/text/RuleBasedCollator;->doTertiaryBytes(IZLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    .line 3030
    :cond_11
    iget-boolean v0, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_utilCompare4_:Z

    if-eqz v0, :cond_a

    if-eqz v15, :cond_a

    .line 3031
    iget-object v0, v9, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    iget-boolean v1, v0, Lcom/ibm/icu/text/CollationElementIterator;->m_isCodePointHiragana_:Z

    move-object/from16 v0, p0

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p3

    move-object/from16 v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/RuleBasedCollator;->doQuaternaryBytes(ZIIBLcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    goto :goto_4
.end method

.method static getTag(I)I
    .locals 1

    const/high16 v0, 0xf000000

    and-int/2addr p0, v0

    shr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method private static final increase([BII)[B
    .locals 1

    .line 3171
    array-length v0, p0

    add-int/2addr v0, p2

    new-array p2, v0, [B

    const/4 v0, 0x0

    .line 3172
    invoke-static {p0, v0, p2, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2
.end method

.method private static final increase([III)[I
    .locals 1

    .line 3185
    array-length v0, p0

    add-int/2addr v0, p2

    new-array p2, v0, [I

    const/4 v0, 0x0

    .line 3186
    invoke-static {p0, v0, p2, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2
.end method

.method private final init()V
    .locals 4

    const/4 v0, 0x0

    .line 4183
    iput-char v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    :goto_0
    iget-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    const/16 v2, 0x300

    const/4 v3, 0x1

    if-ge v1, v2, :cond_1

    .line 4185
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isUnsafe(C)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 4183
    :cond_0
    iget-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    add-int/2addr v1, v3

    int-to-char v1, v1

    iput-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    goto :goto_0

    .line 4190
    :cond_1
    :goto_1
    iput-char v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    :goto_2
    iget-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    if-ge v1, v2, :cond_3

    .line 4192
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->isContractionEnd(C)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_3

    .line 4190
    :cond_2
    iget-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    add-int/2addr v1, v3

    int-to-char v1, v1

    iput-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    goto :goto_2

    .line 4196
    :cond_3
    :goto_3
    iput-boolean v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 4197
    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultStrength_:I

    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->setStrength(I)V

    .line 4198
    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultDecomposition_:I

    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->setDecomposition(I)V

    .line 4199
    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultVariableTopValue_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    .line 4200
    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsFrenchCollation_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    .line 4201
    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsAlternateHandlingShifted_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    .line 4202
    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsCaseLevel_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    .line 4203
    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultCaseFirst_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    .line 4204
    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsHiragana4_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    .line 4205
    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsNumericCollation_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    .line 4206
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 4207
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultReorderCodes_:[I

    if-eqz v0, :cond_4

    .line 4208
    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    .line 4210
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    .line 4212
    :goto_4
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void
.end method

.method private init(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2538
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->setWithUCAData()V

    .line 2539
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder;

    invoke-direct {v0, p1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;-><init>(Ljava/lang/String;)V

    .line 2540
    invoke-virtual {v0, p0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->setRules(Lcom/ibm/icu/text/RuleBasedCollator;)V

    .line 2541
    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    .line 2542
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->init()V

    .line 2543
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->buildPermutationTable()V

    return-void
.end method

.method static isCompressible(I)Z
    .locals 1

    const/16 v0, 0x5b

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static final isContinuation(I)Z
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/16 v0, 0xc0

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isSpecial(I)Z
    .locals 1

    const/high16 v0, -0x10000000

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private processSpecials(Lcom/ibm/icu/text/RuleBasedCollator$contContext;)V
    .locals 8

    .line 936
    new-instance v0, Lcom/ibm/icu/impl/TrieIterator;

    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v1, v1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/TrieIterator;-><init>(Lcom/ibm/icu/impl/Trie;)V

    .line 937
    new-instance v1, Lcom/ibm/icu/util/RangeValueIterator$Element;

    invoke-direct {v1}, Lcom/ibm/icu/util/RangeValueIterator$Element;-><init>()V

    .line 938
    :cond_0
    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/TrieIterator;->next(Lcom/ibm/icu/util/RangeValueIterator$Element;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 939
    iget v2, v1, Lcom/ibm/icu/util/RangeValueIterator$Element;->start:I

    .line 940
    iget v3, v1, Lcom/ibm/icu/util/RangeValueIterator$Element;->limit:I

    .line 941
    iget v4, v1, Lcom/ibm/icu/util/RangeValueIterator$Element;->value:I

    .line 942
    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v6, 0x200

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 944
    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 945
    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v6

    const/16 v7, 0xb

    if-ne v6, v7, :cond_1

    iget-boolean v6, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->addPrefixes:Z

    if-nez v6, :cond_2

    :cond_1
    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_4

    :cond_2
    :goto_0
    if-ge v2, v3, :cond_0

    .line 949
    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->removedContractions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v6, :cond_3

    iget-object v6, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->removedContractions:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v6, v2}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    int-to-char v6, v2

    .line 955
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 956
    invoke-direct {p0, p1, v5, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->addSpecial(Lcom/ibm/icu/text/RuleBasedCollator$contContext;Ljava/lang/StringBuilder;I)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 959
    :cond_4
    iget-object v5, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v5, :cond_0

    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    :goto_2
    if-ge v2, v3, :cond_0

    .line 961
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->expansions:Lcom/ibm/icu/text/UnicodeSet;

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4, v2}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    move v2, v5

    goto :goto_2

    :cond_5
    return-void
.end method

.method private final releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V
    .locals 0

    .line 4850
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4851
    iget-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->frozenLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    :cond_0
    return-void
.end method

.method private final resizeLatinOneTable(I)V
    .locals 5

    mul-int/lit8 v0, p1, 0x3

    .line 4281
    new-array v0, v0, [I

    .line 4282
    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    if-ge p1, v1, :cond_0

    move v1, p1

    .line 4284
    :cond_0
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4285
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    invoke-static {v2, v3, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4286
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    mul-int/lit8 v3, v3, 0x2

    mul-int/lit8 v4, p1, 0x2

    invoke-static {v2, v3, v0, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4287
    iput p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    .line 4288
    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    return-void
.end method

.method private static reverseBuffer([BII)V
    .locals 3

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2810
    aget-byte v0, p0, p1

    add-int/lit8 v1, p1, 0x1

    .line 2811
    aget-byte v2, p0, p2

    aput-byte v2, p0, p1

    add-int/lit8 p1, p2, -0x1

    .line 2812
    aput-byte v0, p0, p2

    move p2, p1

    move p1, v1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final setUpLatinOne()Z
    .locals 17

    move-object/from16 v0, p0

    .line 4292
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-boolean v3, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reallocLatinOneCEs_:Z

    if-eqz v3, :cond_0

    goto :goto_0

    .line 4297
    :cond_0
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v1, 0x393

    new-array v1, v1, [I

    .line 4293
    iput-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    const/16 v1, 0x131

    .line 4294
    iput v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    .line 4295
    iput-boolean v2, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reallocLatinOneCEs_:Z

    .line 4299
    :goto_1
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    const/4 v3, 0x0

    if-nez v1, :cond_2

    .line 4300
    new-instance v1, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    invoke-direct {v1, v0, v3}, Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$1;)V

    iput-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_ContInfo_:Lcom/ibm/icu/text/RuleBasedCollator$ContractionInfo;

    :cond_2
    const-string v1, ""

    .line 4305
    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationElementIterator(Ljava/lang/String;)Lcom/ibm/icu/text/CollationElementIterator;

    move-result-object v1

    .line 4307
    new-instance v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;

    invoke-direct {v4, v0, v3}, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator$1;)V

    const/16 v3, 0x100

    const/4 v5, 0x0

    const/16 v6, 0x100

    :goto_2
    const/16 v7, 0xff

    const/4 v8, 0x1

    if-gt v5, v7, :cond_18

    const/16 v7, 0x18

    .line 4312
    iput v7, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    .line 4313
    iput v7, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    .line 4314
    iput v7, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    if-ge v5, v3, :cond_3

    .line 4316
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v9, v5}, Lcom/ibm/icu/impl/IntTrie;->getLatin1LinearValue(C)I

    move-result v9

    goto :goto_3

    .line 4318
    :cond_3
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v9, v5}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v9

    const/high16 v10, -0x10000000

    if-ne v9, v10, :cond_4

    .line 4320
    sget-object v9, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v9, v9, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v9, v5}, Lcom/ibm/icu/impl/IntTrie;->getLeadValue(C)I

    move-result v9

    .line 4323
    :cond_4
    :goto_3
    invoke-static {v9}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v10

    if-nez v10, :cond_5

    .line 4324
    invoke-direct {v0, v5, v9, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->addLatinOneEntry(CILcom/ibm/icu/text/RuleBasedCollator$shiftValues;)V

    goto/16 :goto_c

    .line 4326
    :cond_5
    invoke-static {v9}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v10

    const/4 v11, 0x2

    const/high16 v12, -0x1000000

    if-eq v10, v8, :cond_14

    if-eq v10, v11, :cond_8

    const/16 v7, 0xb

    if-eq v10, v7, :cond_6

    const/16 v7, 0xd

    if-eq v10, v7, :cond_14

    .line 4429
    iput-boolean v8, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    return v2

    :cond_6
    const/16 v7, 0xb7

    if-ne v5, v7, :cond_7

    .line 4421
    invoke-direct {v0, v5, v9, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->addLatinOneEntry(CILcom/ibm/icu/text/RuleBasedCollator$shiftValues;)V

    goto/16 :goto_c

    .line 4423
    :cond_7
    iput-boolean v8, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    return v2

    :cond_8
    const v10, 0xfff000

    and-int/2addr v10, v9

    if-eqz v10, :cond_9

    .line 4351
    iput-boolean v8, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    return v2

    :cond_9
    const v10, 0xffffff

    and-int/2addr v10, v9

    .line 4355
    iget v13, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    sub-int/2addr v10, v13

    and-int/lit16 v13, v6, 0xfff

    shl-int/lit8 v13, v13, 0xc

    or-int/2addr v9, v13

    .line 4359
    iget-object v13, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aput v9, v13, v5

    .line 4360
    iget v14, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int v15, v14, v5

    aput v9, v13, v15

    mul-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v5

    .line 4361
    aput v9, v13, v14

    .line 4367
    :cond_a
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    aget v9, v9, v10

    .line 4368
    invoke-static {v9}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v13

    if-eqz v13, :cond_10

    invoke-static {v9}, Lcom/ibm/icu/text/RuleBasedCollator;->getTag(I)I

    move-result v13

    if-ne v13, v8, :cond_10

    const v13, 0xfffff0

    and-int/2addr v13, v9

    shr-int/lit8 v13, v13, 0x4

    .line 4372
    iget v14, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    sub-int/2addr v13, v14

    and-int/lit8 v9, v9, 0xf

    if-eqz v9, :cond_d

    const/4 v14, 0x0

    :goto_4
    if-ge v14, v9, :cond_12

    .line 4378
    iget v15, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    if-ltz v15, :cond_c

    iget v15, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    if-ltz v15, :cond_c

    iget v15, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    if-gez v15, :cond_b

    goto :goto_5

    .line 4384
    :cond_b
    iget-object v15, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    add-int v16, v13, v14

    aget v15, v15, v16

    invoke-direct {v0, v6, v15, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->addLatinOneEntry(CILcom/ibm/icu/text/RuleBasedCollator$shiftValues;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 4379
    :cond_c
    :goto_5
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aput v12, v9, v6

    .line 4380
    iget v13, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int v14, v13, v6

    aput v12, v9, v14

    mul-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v6

    .line 4381
    aput v12, v9, v13

    goto :goto_8

    .line 4387
    :cond_d
    :goto_6
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    aget v9, v9, v13

    if-eqz v9, :cond_12

    .line 4388
    iget v9, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    if-ltz v9, :cond_f

    iget v9, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    if-ltz v9, :cond_f

    iget v9, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    if-gez v9, :cond_e

    goto :goto_7

    .line 4394
    :cond_e
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    add-int/lit8 v14, v13, 0x1

    aget v9, v9, v13

    invoke-direct {v0, v6, v9, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->addLatinOneEntry(CILcom/ibm/icu/text/RuleBasedCollator$shiftValues;)V

    move v13, v14

    goto :goto_6

    .line 4389
    :cond_f
    :goto_7
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aput v12, v9, v6

    .line 4390
    iget v13, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int v14, v13, v6

    aput v12, v9, v14

    mul-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v6

    .line 4391
    aput v12, v9, v13

    goto :goto_8

    .line 4398
    :cond_10
    invoke-static {v9}, Lcom/ibm/icu/text/RuleBasedCollator;->isSpecial(I)Z

    move-result v13

    if-nez v13, :cond_11

    add-int/lit8 v13, v6, 0x1

    int-to-char v13, v13

    .line 4399
    invoke-direct {v0, v6, v9, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->addLatinOneEntry(CILcom/ibm/icu/text/RuleBasedCollator$shiftValues;)V

    move v6, v13

    goto :goto_9

    .line 4401
    :cond_11
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aput v12, v9, v6

    .line 4402
    iget v13, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int v14, v13, v6

    aput v12, v9, v14

    mul-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v6

    .line 4403
    aput v12, v9, v13

    :cond_12
    :goto_8
    add-int/lit8 v6, v6, 0x1

    int-to-char v6, v6

    :goto_9
    add-int/lit8 v10, v10, 0x1

    .line 4407
    iput v7, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    .line 4408
    iput v7, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    .line 4409
    iput v7, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    .line 4410
    iget v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    if-ne v6, v9, :cond_13

    mul-int/lit8 v9, v9, 0x2

    .line 4411
    invoke-direct {v0, v9}, Lcom/ibm/icu/text/RuleBasedCollator;->resizeLatinOneTable(I)V

    .line 4413
    :cond_13
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    aget-char v9, v9, v10

    const v13, 0xffff

    if-ne v9, v13, :cond_a

    goto :goto_c

    .line 4332
    :cond_14
    invoke-static {v5}, Lcom/ibm/icu/lang/UCharacter;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 4333
    :goto_a
    invoke-virtual {v1}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_17

    .line 4334
    iget v8, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->primShift:I

    if-ltz v8, :cond_16

    iget v8, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->secShift:I

    if-ltz v8, :cond_16

    iget v8, v4, Lcom/ibm/icu/text/RuleBasedCollator$shiftValues;->terShift:I

    if-gez v8, :cond_15

    goto :goto_b

    .line 4340
    :cond_15
    invoke-direct {v0, v5, v7, v4}, Lcom/ibm/icu/text/RuleBasedCollator;->addLatinOneEntry(CILcom/ibm/icu/text/RuleBasedCollator$shiftValues;)V

    goto :goto_a

    .line 4335
    :cond_16
    :goto_b
    iget-object v7, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    aput v12, v7, v5

    .line 4336
    iget v8, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    add-int v9, v8, v5

    aput v12, v7, v9

    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v5

    .line 4337
    aput v12, v7, v8

    :cond_17
    :goto_c
    add-int/lit8 v5, v5, 0x1

    int-to-char v5, v5

    goto/16 :goto_2

    .line 4435
    :cond_18
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneTableLen_:I

    if-ge v6, v1, :cond_19

    .line 4436
    invoke-direct {v0, v6}, Lcom/ibm/icu/text/RuleBasedCollator;->resizeLatinOneTable(I)V

    :cond_19
    return v8
.end method

.method private setVariableTop(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I
    .locals 2

    .line 700
    iget-object v0, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/CollationElementIterator;->setText(Ljava/lang/String;)V

    .line 701
    iget-object v0, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v0}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result v0

    .line 706
    iget-object v1, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {v1}, Lcom/ibm/icu/text/CollationElementIterator;->getOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne v1, p1, :cond_2

    const/4 p1, -0x1

    if-eq v0, p1, :cond_2

    .line 711
    iget-object p2, p2, Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;->m_srcUtilColEIter_:Lcom/ibm/icu/text/CollationElementIterator;

    invoke-virtual {p2}, Lcom/ibm/icu/text/CollationElementIterator;->next()I

    move-result p2

    const/high16 v1, -0x10000

    if-eq p2, p1, :cond_1

    .line 713
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result p1

    if-eqz p1, :cond_0

    and-int p1, p2, v1

    if-nez p1, :cond_0

    goto :goto_0

    .line 715
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Variable top argument string can only have a single collation element that has less than or equal to two PRIMARY strength bytes"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    and-int p1, v0, v1

    shr-int/lit8 p2, p1, 0x10

    .line 719
    iput p2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    return p1

    .line 707
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Variable top argument string is a contraction that does not exist in the Collation order"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private updateInternalState()V
    .locals 7

    .line 4122
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v1, 0x19

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/16 v0, 0xc0

    .line 4123
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    goto :goto_0

    .line 4125
    :cond_0
    iput v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    .line 4128
    :goto_0
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    const/4 v3, 0x5

    if-nez v0, :cond_3

    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v4, 0x10

    if-ne v0, v4, :cond_1

    goto :goto_1

    :cond_1
    const/16 v4, 0xff

    .line 4135
    iput v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    const/16 v4, 0x40

    .line 4136
    iput v4, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    if-ne v0, v1, :cond_2

    const/16 v0, 0xc5

    .line 4138
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    .line 4139
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    const/16 v0, 0x86

    .line 4140
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    goto :goto_2

    .line 4142
    :cond_2
    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    const/16 v0, 0x45

    .line 4143
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    .line 4144
    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    goto :goto_2

    :cond_3
    :goto_1
    const/16 v0, 0x3f

    .line 4129
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    .line 4130
    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    const/16 v0, 0x80

    .line 4131
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    const/16 v0, 0x85

    .line 4132
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    .line 4133
    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    .line 4149
    :goto_2
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const-wide v3, 0x3fe55810624dd2f2L    # 0.667

    int-to-double v5, v0

    .line 4151
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v3

    double-to-int v3, v5

    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    sub-int/2addr v0, v3

    .line 4152
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    .line 4154
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    const/4 v3, 0x2

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v0

    if-ne v0, v3, :cond_4

    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    if-nez v0, :cond_4

    .line 4156
    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isSimple3_:Z

    goto :goto_3

    .line 4158
    :cond_4
    iput-boolean v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isSimple3_:Z

    .line 4160
    :goto_3
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    if-nez v0, :cond_8

    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v0

    if-gt v0, v3, :cond_8

    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    if-nez v0, :cond_8

    .line 4162
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneCEs_:[I

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    if-eqz v0, :cond_5

    goto :goto_4

    .line 4171
    :cond_5
    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    goto :goto_6

    .line 4163
    :cond_6
    :goto_4
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->setUpLatinOne()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 4164
    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    goto :goto_5

    .line 4166
    :cond_7
    iput-boolean v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    .line 4167
    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 4169
    :goto_5
    iput-boolean v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    goto :goto_6

    .line 4174
    :cond_8
    iput-boolean v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneUse_:Z

    :goto_6
    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 229
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->clone(Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic cloneAsThawed()Lcom/ibm/icu/text/Collator;
    .locals 1

    .line 192
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->cloneAsThawed()Lcom/ibm/icu/text/RuleBasedCollator;

    move-result-object v0

    return-object v0
.end method

.method public cloneAsThawed()Lcom/ibm/icu/text/RuleBasedCollator;
    .locals 1

    const/4 v0, 0x0

    .line 316
    :try_start_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->clone(Z)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/RuleBasedCollator;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public bridge synthetic cloneAsThawed()Ljava/lang/Object;
    .locals 1

    .line 192
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->cloneAsThawed()Lcom/ibm/icu/text/RuleBasedCollator;

    move-result-object v0

    return-object v0
.end method

.method public compare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 1414
    :try_start_0
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationBuffer()Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    move-result-object v0

    .line 1415
    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->compare(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1417
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    return p1

    :catchall_0
    move-exception p1

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    throw p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 1285
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v0

    .line 1288
    :cond_2
    check-cast p1, Lcom/ibm/icu/text/RuleBasedCollator;

    .line 1290
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v2

    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v3

    if-ne v2, v3, :cond_18

    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v2

    invoke-virtual {p1}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v3

    if-ne v2, v3, :cond_18

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    if-ne v2, v3, :cond_18

    iget v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    iget v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    if-ne v2, v3, :cond_18

    iget-boolean v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    iget-boolean v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    if-ne v2, v3, :cond_18

    iget-boolean v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    iget-boolean v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    if-ne v2, v3, :cond_18

    iget-boolean v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    iget-boolean v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    if-ne v2, v3, :cond_18

    iget-boolean v2, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    iget-boolean v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    if-eq v2, v3, :cond_3

    goto/16 :goto_b

    .line 1297
    :cond_3
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    if-eqz v3, :cond_5

    const/4 v3, 0x1

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    :goto_1
    xor-int/2addr v2, v3

    if-eqz v2, :cond_6

    return v0

    .line 1300
    :cond_6
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    if-eqz v2, :cond_9

    .line 1301
    array-length v2, v2

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    array-length v3, v3

    if-eq v2, v3, :cond_7

    return v0

    :cond_7
    const/4 v2, 0x0

    .line 1304
    :goto_2
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    array-length v4, v3

    if-ge v2, v4, :cond_9

    .line 1305
    aget v3, v3, v2

    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    aget v4, v4, v2

    if-eq v3, v4, :cond_8

    return v0

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1310
    :cond_9
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    if-ne v2, v3, :cond_a

    const/4 v2, 0x1

    goto :goto_3

    :cond_a
    const/4 v2, 0x0

    :goto_3
    if-nez v2, :cond_b

    .line 1311
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    if-eqz v3, :cond_b

    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    if-eqz v4, :cond_b

    .line 1312
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    :cond_b
    if-eqz v2, :cond_17

    const-string v3, "collation"

    .line 1314
    invoke-static {v3}, Lcom/ibm/icu/impl/ICUDebug;->enabled(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c

    goto/16 :goto_a

    .line 1317
    :cond_c
    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    if-ne v2, v3, :cond_16

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    if-ne v2, v3, :cond_16

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    if-ne v2, v3, :cond_16

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    if-ne v2, v3, :cond_16

    iget-boolean v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isSimple3_:Z

    iget-boolean v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_isSimple3_:Z

    if-ne v2, v3, :cond_16

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    if-ne v2, v3, :cond_16

    iget-char v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    iget-char v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    if-ne v2, v3, :cond_16

    iget-char v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    iget-char v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    if-ne v2, v3, :cond_16

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    if-ne v2, v3, :cond_16

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    iget v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    if-ne v2, v3, :cond_16

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-nez v2, :cond_d

    goto/16 :goto_9

    .line 1325
    :cond_d
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v2, v3}, Lcom/ibm/icu/impl/IntTrie;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const v2, 0x10ffff

    :goto_4
    if-ltz v2, :cond_12

    .line 1329
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v3, v2}, Lcom/ibm/icu/impl/IntTrie;->getCodePointValue(I)I

    move-result v3

    .line 1330
    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    invoke-virtual {v4, v2}, Lcom/ibm/icu/impl/IntTrie;->getCodePointValue(I)I

    move-result v4

    if-eq v3, v4, :cond_11

    const/high16 v5, -0x1000000

    and-int v6, v3, v5

    and-int/2addr v5, v4

    if-ne v6, v5, :cond_10

    const v5, 0xffffff

    and-int/2addr v3, v5

    and-int/2addr v4, v5

    const/high16 v5, -0xf000000

    if-ne v6, v5, :cond_e

    .line 1337
    iget v5, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    shl-int/lit8 v5, v5, 0x4

    sub-int/2addr v3, v5

    .line 1338
    iget v5, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    shl-int/lit8 v5, v5, 0x4

    :goto_5
    sub-int/2addr v4, v5

    goto :goto_6

    :cond_e
    const/high16 v5, -0xe000000

    if-ne v6, v5, :cond_f

    .line 1340
    iget v5, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    sub-int/2addr v3, v5

    .line 1341
    iget v5, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    goto :goto_5

    :cond_f
    :goto_6
    if-ne v3, v4, :cond_10

    goto :goto_7

    :cond_10
    return v0

    :cond_11
    :goto_7
    add-int/lit8 v2, v2, -0x1

    goto :goto_4

    .line 1351
    :cond_12
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([C[C)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    iget-object v3, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v2

    if-nez v2, :cond_13

    goto :goto_9

    :cond_13
    const/4 v2, 0x0

    .line 1359
    :goto_8
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    array-length v3, v3

    if-ge v2, v3, :cond_15

    .line 1360
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    aget-byte v3, v3, v2

    iget-object v4, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    aget-byte v4, v4, v2

    if-eq v3, v4, :cond_14

    return v0

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_15
    return v1

    :cond_16
    :goto_9
    return v0

    :cond_17
    :goto_a
    return v2

    :cond_18
    :goto_b
    return v0
.end method

.method public freeze()Lcom/ibm/icu/text/Collator;
    .locals 1

    .line 303
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 304
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->frozenLock:Ljava/util/concurrent/locks/Lock;

    :cond_0
    return-object p0
.end method

.method public bridge synthetic freeze()Ljava/lang/Object;
    .locals 1

    .line 192
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->freeze()Lcom/ibm/icu/text/Collator;

    move-result-object v0

    return-object v0
.end method

.method public getCollationElementIterator(Lcom/ibm/icu/text/UCharacterIterator;)Lcom/ibm/icu/text/CollationElementIterator;
    .locals 1

    .line 284
    new-instance v0, Lcom/ibm/icu/text/CollationElementIterator;

    invoke-direct {v0, p1, p0}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Lcom/ibm/icu/text/UCharacterIterator;Lcom/ibm/icu/text/RuleBasedCollator;)V

    return-object v0
.end method

.method public getCollationElementIterator(Ljava/lang/String;)Lcom/ibm/icu/text/CollationElementIterator;
    .locals 1

    .line 261
    new-instance v0, Lcom/ibm/icu/text/CollationElementIterator;

    invoke-direct {v0, p1, p0}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator;)V

    return-object v0
.end method

.method public getCollationElementIterator(Ljava/text/CharacterIterator;)Lcom/ibm/icu/text/CollationElementIterator;
    .locals 1

    .line 272
    invoke-interface {p1}, Ljava/text/CharacterIterator;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/text/CharacterIterator;

    .line 273
    new-instance v0, Lcom/ibm/icu/text/CollationElementIterator;

    invoke-direct {v0, p1, p0}, Lcom/ibm/icu/text/CollationElementIterator;-><init>(Ljava/text/CharacterIterator;Lcom/ibm/icu/text/RuleBasedCollator;)V

    return-object v0
.end method

.method public getCollationKey(Ljava/lang/String;)Lcom/ibm/icu/text/CollationKey;
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1036
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationBuffer()Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    move-result-object v0

    .line 1037
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)Lcom/ibm/icu/text/CollationKey;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1039
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    throw p1
.end method

.method public getContractionsAndExpansions(Lcom/ibm/icu/text/UnicodeSet;Lcom/ibm/icu/text/UnicodeSet;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 984
    invoke-virtual {p1}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    :cond_0
    if-eqz p2, :cond_1

    .line 987
    invoke-virtual {p2}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    .line 989
    :cond_1
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getRules()Ljava/lang/String;

    move-result-object v0

    .line 991
    :try_start_0
    new-instance v1, Lcom/ibm/icu/text/CollationRuleParser;

    invoke-direct {v1, v0}, Lcom/ibm/icu/text/CollationRuleParser;-><init>(Ljava/lang/String;)V

    .line 992
    new-instance v0, Lcom/ibm/icu/text/RuleBasedCollator$contContext;

    sget-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v7, v1, Lcom/ibm/icu/text/CollationRuleParser;->m_removeSet_:Lcom/ibm/icu/text/UnicodeSet;

    move-object v2, v0

    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    move v8, p3

    invoke-direct/range {v2 .. v8}, Lcom/ibm/icu/text/RuleBasedCollator$contContext;-><init>(Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/RuleBasedCollator;Lcom/ibm/icu/text/UnicodeSet;Lcom/ibm/icu/text/UnicodeSet;Lcom/ibm/icu/text/UnicodeSet;Z)V

    .line 996
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->processSpecials(Lcom/ibm/icu/text/RuleBasedCollator$contContext;)V

    .line 998
    iput-object p0, v0, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->coll:Lcom/ibm/icu/text/RuleBasedCollator;

    const/4 p1, 0x0

    .line 999
    iput-object p1, v0, Lcom/ibm/icu/text/RuleBasedCollator$contContext;->removedContractions:Lcom/ibm/icu/text/UnicodeSet;

    .line 1000
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->processSpecials(Lcom/ibm/icu/text/RuleBasedCollator$contContext;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1002
    throw p1
.end method

.method public getNumericCollation()Z
    .locals 1

    .line 1220
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    return v0
.end method

.method public getRawCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;)Lcom/ibm/icu/text/RawCollationKey;
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1068
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationBuffer()Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    move-result-object v0

    .line 1069
    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->getRawCollationKey(Ljava/lang/String;Lcom/ibm/icu/text/RawCollationKey;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)Lcom/ibm/icu/text/RawCollationKey;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1071
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    throw p1
.end method

.method public getReorderCodes()[I
    .locals 1

    .line 1233
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    if-eqz v0, :cond_0

    .line 1234
    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0

    .line 1236
    :cond_0
    invoke-static {}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->access$100()[I

    move-result-object v0

    return-object v0
.end method

.method public getRules()Ljava/lang/String;
    .locals 1

    .line 814
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    return-object v0
.end method

.method public getRules(Z)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 830
    iget-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    return-object p1

    .line 833
    :cond_0
    sget-object p1, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTailoredSet()Lcom/ibm/icu/text/UnicodeSet;
    .locals 2

    .line 845
    :try_start_0
    new-instance v0, Lcom/ibm/icu/text/CollationRuleParser;

    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getRules()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/CollationRuleParser;-><init>(Ljava/lang/String;)V

    .line 846
    invoke-virtual {v0}, Lcom/ibm/icu/text/CollationRuleParser;->getTailoredSet()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 848
    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "A tailoring rule should not have errors. Something is quite wrong!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUCAVersion()Lcom/ibm/icu/util/VersionInfo;
    .locals 1

    .line 4830
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v0, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    return-object v0
.end method

.method public getVariableTop()I
    .locals 1

    .line 1207
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    shl-int/lit8 v0, v0, 0x10

    return v0
.end method

.method public getVersion()Lcom/ibm/icu/util/VersionInfo;
    .locals 4

    .line 4800
    sget-object v0, Lcom/ibm/icu/util/VersionInfo;->UCOL_RUNTIME_VERSION:Lcom/ibm/icu/util/VersionInfo;

    invoke-virtual {v0}, Lcom/ibm/icu/util/VersionInfo;->getMajor()I

    move-result v0

    .line 4802
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_version_:Lcom/ibm/icu/util/VersionInfo;

    invoke-virtual {v1}, Lcom/ibm/icu/util/VersionInfo;->getMajor()I

    move-result v1

    shl-int/lit8 v0, v0, 0xb

    shl-int/lit8 v1, v1, 0x6

    or-int/2addr v0, v1

    or-int/lit8 v0, v0, 0x0

    const v1, 0xffff

    and-int/2addr v0, v1

    shr-int/lit8 v1, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 4814
    iget-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_version_:Lcom/ibm/icu/util/VersionInfo;

    invoke-virtual {v2}, Lcom/ibm/icu/util/VersionInfo;->getMinor()I

    move-result v2

    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

    invoke-virtual {v3}, Lcom/ibm/icu/util/VersionInfo;->getMajor()I

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/ibm/icu/util/VersionInfo;->getInstance(IIII)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 1374
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getRules()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    .line 1378
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public isAlternateHandlingShifted()Z
    .locals 1

    .line 1159
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    return v0
.end method

.method public isCaseLevel()Z
    .locals 1

    .line 1172
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    return v0
.end method

.method final isContractionEnd(C)Z
    .locals 4

    .line 2209
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 2213
    :cond_0
    iget-char v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    const/4 v2, 0x0

    if-ge p1, v0, :cond_1

    return v2

    :cond_1
    const/16 v0, 0x2100

    if-lt p1, v0, :cond_2

    and-int/lit16 p1, p1, 0x1fff

    int-to-char p1, p1

    add-int/lit16 p1, p1, 0x100

    int-to-char p1, p1

    .line 2221
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    shr-int/lit8 v3, p1, 0x3

    aget-byte v0, v0, v3

    and-int/lit8 p1, p1, 0x7

    shr-int p1, v0, p1

    and-int/2addr p1, v1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isFrenchCollation()Z
    .locals 1

    .line 1184
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    return v0
.end method

.method public isFrozen()Z
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->frozenLock:Ljava/util/concurrent/locks/Lock;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isHiraganaQuaternary()Z
    .locals 1

    .line 1196
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    return v0
.end method

.method public isLowerCaseFirst()Z
    .locals 2

    .line 1144
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v1, 0x18

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method final isUnsafe(C)Z
    .locals 4

    .line 2185
    iget-char v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    const/4 v1, 0x0

    if-ge p1, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x2100

    const/4 v2, 0x1

    if-lt p1, v0, :cond_3

    .line 2190
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    and-int/lit16 p1, p1, 0x1fff

    int-to-char p1, p1

    add-int/lit16 p1, p1, 0x100

    int-to-char p1, p1

    goto :goto_1

    :cond_2
    :goto_0
    return v2

    .line 2197
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    shr-int/lit8 v3, p1, 0x3

    aget-byte v0, v0, v3

    and-int/lit8 p1, p1, 0x7

    shr-int p1, v0, p1

    and-int/2addr p1, v2

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public isUpperCaseFirst()Z
    .locals 2

    .line 1129
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v1, 0x19

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setAlternateHandlingDefault()V
    .locals 2

    .line 459
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 463
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsAlternateHandlingShifted_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    .line 464
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 460
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setAlternateHandlingShifted(Z)V
    .locals 1

    .line 592
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 596
    iput-boolean p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    .line 597
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 593
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setCaseFirstDefault()V
    .locals 2

    .line 439
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 443
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultCaseFirst_:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    .line 444
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 446
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultCaseFirst_:I

    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    .line 447
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 440
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setCaseLevel(Z)V
    .locals 1

    .line 621
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 625
    iput-boolean p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    .line 626
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 622
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCaseLevelDefault()V
    .locals 2

    .line 476
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 480
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsCaseLevel_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    .line 481
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 477
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setDecompositionDefault()V
    .locals 2

    .line 493
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 497
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultDecomposition_:I

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setDecomposition(I)V

    .line 498
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 494
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFrenchCollation(Z)V
    .locals 1

    .line 565
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 569
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    .line 570
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 572
    :cond_0
    iput-boolean p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    .line 573
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 566
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFrenchCollationDefault()V
    .locals 2

    .line 510
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 514
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    iget-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsFrenchCollation_:Z

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    .line 515
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 517
    :cond_0
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsFrenchCollation_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    .line 518
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 511
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setHiraganaQuaternary(Z)V
    .locals 1

    .line 337
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 341
    iput-boolean p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    .line 342
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 338
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setHiraganaQuaternaryDefault()V
    .locals 2

    .line 354
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 358
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsHiragana4_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    .line 359
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 355
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setLowerCaseFirst(Z)V
    .locals 2

    .line 410
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 415
    iget p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v1, 0x18

    if-eq p1, v1, :cond_0

    .line 416
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 418
    :cond_0
    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    goto :goto_0

    .line 420
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v1, 0x10

    if-eq p1, v1, :cond_2

    .line 421
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 423
    :cond_2
    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    .line 425
    :goto_0
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 411
    :cond_3
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setNumericCollation(Z)V
    .locals 1

    .line 753
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 758
    iput-boolean p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    .line 759
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 754
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setNumericCollationDefault()V
    .locals 2

    .line 544
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 548
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsNumericCollation_:Z

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setNumericCollation(Z)V

    .line 549
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 545
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs setReorderCodes([I)V
    .locals 1

    .line 792
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 796
    array-length v0, p1

    if-lez v0, :cond_0

    .line 797
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 799
    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_reorderCodes_:[I

    .line 801
    :goto_0
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->buildPermutationTable()V

    return-void

    .line 793
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setStrength(I)V
    .locals 0

    .line 652
    invoke-super {p0, p1}, Lcom/ibm/icu/text/Collator;->setStrength(I)V

    .line 653
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void
.end method

.method public setStrengthDefault()V
    .locals 1

    .line 530
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultStrength_:I

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setStrength(I)V

    .line 531
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void
.end method

.method public setUpperCaseFirst(Z)V
    .locals 2

    .line 377
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 382
    iget p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v1, 0x19

    if-eq p1, v1, :cond_0

    .line 383
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 385
    :cond_0
    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    goto :goto_0

    .line 387
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    const/16 v1, 0x10

    if-eq p1, v1, :cond_2

    .line 388
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneRegenTable_:Z

    .line 390
    :cond_2
    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    .line 392
    :goto_0
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->updateInternalState()V

    return-void

    .line 378
    :cond_3
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setVariableTop(Ljava/lang/String;)I
    .locals 1

    .line 681
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 685
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 691
    :try_start_0
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->getCollationBuffer()Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;

    move-result-object v0

    .line 692
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setVariableTop(Ljava/lang/String;Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 694
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    return p1

    :catchall_0
    move-exception p1

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->releaseCollationBuffer(Lcom/ibm/icu/text/RuleBasedCollator$CollationBuffer;)V

    throw p1

    .line 686
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Variable top argument string can not be null or zero in length."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 682
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setVariableTop(I)V
    .locals 1

    .line 735
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    shr-int/lit8 p1, p1, 0x10

    .line 739
    iput p1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    return-void

    .line 736
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method final setWithUCAData()V
    .locals 2

    const/4 v0, 0x1

    .line 2135
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    .line 2137
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_addition3_:I

    .line 2138
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottom3_:I

    .line 2139
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_bottomCount3_:I

    .line 2140
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseFirst_:I

    .line 2141
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_caseSwitch_:I

    .line 2142
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_common3_:I

    .line 2143
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    .line 2144
    invoke-virtual {v0}, Lcom/ibm/icu/text/RuleBasedCollator;->getDecomposition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setDecomposition(I)V

    .line 2145
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultCaseFirst_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultCaseFirst_:I

    .line 2146
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultDecomposition_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultDecomposition_:I

    .line 2147
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsAlternateHandlingShifted_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsAlternateHandlingShifted_:Z

    .line 2148
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsCaseLevel_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsCaseLevel_:Z

    .line 2149
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsFrenchCollation_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsFrenchCollation_:Z

    .line 2150
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsHiragana4_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsHiragana4_:Z

    .line 2151
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultStrength_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultStrength_:I

    .line 2152
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultVariableTopValue_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultVariableTopValue_:I

    .line 2153
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsNumericCollation_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_defaultIsNumericCollation_:Z

    .line 2154
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    .line 2155
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isAlternateHandlingShifted_:Z

    .line 2156
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isCaseLevel_:Z

    .line 2157
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isFrenchCollation_:Z

    .line 2158
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isHiragana4_:Z

    .line 2159
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isJamoSpecial_:Z

    .line 2160
    iget-boolean v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isSimple3_:Z

    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isSimple3_:Z

    .line 2161
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_mask3_:I

    .line 2162
    iget-char v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    iput-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    .line 2163
    iget-char v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    iput-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    .line 2164
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_rules_:Ljava/lang/String;

    .line 2165
    invoke-virtual {v0}, Lcom/ibm/icu/text/RuleBasedCollator;->getStrength()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setStrength(I)V

    .line 2166
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_top3_:I

    .line 2167
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_topCount3_:I

    .line 2168
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_variableTopValue_:I

    .line 2169
    iget-boolean v0, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_isNumericCollation_:Z

    .line 2170
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedCollator;->setWithUCATables()V

    const/4 v0, 0x0

    .line 2171
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->latinOneFailed_:Z

    return-void
.end method

.method final setWithUCATables()V
    .locals 2

    .line 2117
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionOffset_:I

    .line 2118
    iget v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    iput v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionOffset_:I

    .line 2119
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansion_:[I

    .line 2120
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionIndex_:[C

    .line 2121
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionCE_:[I

    .line 2122
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_trie_:Lcom/ibm/icu/impl/IntTrie;

    .line 2123
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    .line 2124
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    .line 2125
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_unsafe_:[B

    .line 2126
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    iput-object v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_contractionEnd_:[B

    .line 2127
    iget-char v1, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    iput-char v1, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minUnsafe_:C

    .line 2128
    iget-char v0, v0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    iput-char v0, p0, Lcom/ibm/icu/text/RuleBasedCollator;->m_minContractionEnd_:C

    return-void
.end method
