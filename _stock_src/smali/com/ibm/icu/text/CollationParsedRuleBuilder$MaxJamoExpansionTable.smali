.class Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;
.super Ljava/lang/Object;
.source "CollationParsedRuleBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationParsedRuleBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MaxJamoExpansionTable"
.end annotation


# instance fields
.field m_endExpansionCE_:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field m_isV_:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field m_maxLSize_:B

.field m_maxTSize_:B

.field m_maxVSize_:B


# direct methods
.method constructor <init>()V
    .locals 3

    .line 789
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 790
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    .line 791
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_isV_:Ljava/util/List;

    .line 792
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    new-instance v1, Ljava/lang/Integer;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 793
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_isV_:Ljava/util/List;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    .line 794
    iput-byte v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxLSize_:B

    .line 795
    iput-byte v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxVSize_:B

    .line 796
    iput-byte v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxTSize_:B

    return-void
.end method

.method constructor <init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;)V
    .locals 2

    .line 799
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 800
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_endExpansionCE_:Ljava/util/List;

    .line 801
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_isV_:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_isV_:Ljava/util/List;

    .line 802
    iget-byte v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxLSize_:B

    iput-byte v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxLSize_:B

    .line 803
    iget-byte v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxVSize_:B

    iput-byte v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxVSize_:B

    .line 804
    iget-byte p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxTSize_:B

    iput-byte p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$MaxJamoExpansionTable;->m_maxTSize_:B

    return-void
.end method
