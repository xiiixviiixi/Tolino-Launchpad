.class final Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;
.super Ljava/lang/Object;
.source "CollationParsedRuleBuilder.java"

# interfaces
.implements Lcom/ibm/icu/impl/TrieBuilder$DataManipulate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationParsedRuleBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BuildTable"
.end annotation


# instance fields
.field cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

.field m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

.field m_contrEndCP_:[B

.field m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

.field m_expansions_:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

.field m_maxExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

.field m_maxJamoExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

.field m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

.field m_prefixLookup_:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;",
            "Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;",
            ">;"
        }
    .end annotation
.end field

.field m_unsafeCP_:[B


# direct methods
.method constructor <init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;)V
    .locals 4

    .line 1053
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1084
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    .line 1054
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    .line 1055
    new-instance v0, Lcom/ibm/icu/impl/IntTrieBuilder;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/IntTrieBuilder;-><init>(Lcom/ibm/icu/impl/IntTrieBuilder;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    .line 1056
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_expansions_:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_expansions_:Ljava/util/List;

    .line 1057
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    .line 1058
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    iput-object v1, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    .line 1059
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    .line 1060
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    .line 1061
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxJamoExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;-><init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxJamoExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

    .line 1063
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    array-length v0, v0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    .line 1064
    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1066
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    array-length v0, v0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    .line 1067
    iget-object p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    array-length v1, v0

    invoke-static {p1, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method constructor <init>(Lcom/ibm/icu/text/CollationRuleParser;)V
    .locals 8

    .line 1012
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1084
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->cmLookup:Lcom/ibm/icu/text/CollationParsedRuleBuilder$CombinClassTable;

    .line 1013
    new-instance v0, Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {v0}, Lcom/ibm/icu/text/RuleBasedCollator;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_collator_:Lcom/ibm/icu/text/RuleBasedCollator;

    .line 1014
    invoke-virtual {v0}, Lcom/ibm/icu/text/RuleBasedCollator;->setWithUCAData()V

    .line 1015
    new-instance v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    invoke-direct {v0}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;-><init>()V

    .line 1016
    new-instance v1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

    invoke-direct {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;-><init>()V

    .line 1017
    iget-object p1, p1, Lcom/ibm/icu/text/CollationRuleParser;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    iput-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_options_:Lcom/ibm/icu/text/CollationRuleParser$OptionSet;

    .line 1018
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_expansions_:Ljava/util/List;

    .line 1024
    new-instance p1, Lcom/ibm/icu/impl/IntTrieBuilder;

    const/4 v3, 0x0

    const/high16 v4, 0x30000

    const/high16 v6, -0x10000000

    const/4 v7, 0x1

    move-object v2, p1

    move v5, v6

    invoke-direct/range {v2 .. v7}, Lcom/ibm/icu/impl/IntTrieBuilder;-><init>([IIIIZ)V

    iput-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    .line 1026
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_prefixLookup_:Ljava/util/Map;

    .line 1028
    new-instance p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-direct {p1, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;-><init>(Lcom/ibm/icu/impl/IntTrieBuilder;)V

    iput-object p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contractions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$ContractionTable;

    .line 1030
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;

    const/4 p1, 0x0

    const/4 v2, 0x0

    .line 1032
    :goto_0
    sget-object v3, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v3, v3, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    array-length v3, v3

    if-ge v2, v3, :cond_0

    .line 1033
    iget-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    new-instance v4, Ljava/lang/Integer;

    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v5, v5, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCE_:[I

    aget v5, v5, v2

    invoke-direct {v4, v5}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1035
    iget-object v3, v0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxExpansionTable;->m_expansionCESize_:Ljava/util/List;

    new-instance v4, Ljava/lang/Byte;

    sget-object v5, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_:Lcom/ibm/icu/text/RuleBasedCollator;

    iget-object v5, v5, Lcom/ibm/icu/text/RuleBasedCollator;->m_expansionEndCEMaxSize_:[B

    aget-byte v5, v5, v2

    invoke-direct {v4, v5}, Ljava/lang/Byte;-><init>(B)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1038
    :cond_0
    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_maxJamoExpansions_:Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;

    const/16 v0, 0x420

    new-array v1, v0, [B

    .line 1040
    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_unsafeCP_:[B

    new-array v0, v0, [B

    .line 1041
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    .line 1042
    invoke-static {v1, p1}, Ljava/util/Arrays;->fill([BB)V

    .line 1043
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_contrEndCP_:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->fill([BB)V

    return-void
.end method


# virtual methods
.method public getFoldedValue(II)I
    .locals 5

    add-int/lit16 v0, p1, 0x400

    :goto_0
    if-ge p1, v0, :cond_3

    .line 988
    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {v1, p1}, Lcom/ibm/icu/impl/IntTrieBuilder;->getValue(I)I

    move-result v1

    .line 989
    iget-object v2, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$BuildTable;->m_mapping_:Lcom/ibm/icu/impl/IntTrieBuilder;

    invoke-virtual {v2, p1}, Lcom/ibm/icu/impl/IntTrieBuilder;->isInZeroBlock(I)Z

    move-result v2

    .line 990
    invoke-static {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$200(I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    add-int/lit8 p1, p1, 0x20

    goto :goto_0

    .line 993
    :cond_0
    invoke-static {v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$300(I)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0xa

    if-eq v3, v1, :cond_1

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/high16 p1, -0xb000000

    or-int/2addr p1, p2

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method
