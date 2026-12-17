.class Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;
.super Ljava/lang/Object;
.source "CollationParsedRuleBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationParsedRuleBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Elements"
.end annotation


# instance fields
.field m_CELength_:I

.field m_CEs_:[I

.field m_cPointsOffset_:I

.field m_cPoints_:Ljava/lang/String;

.field m_caseBit_:Z

.field m_mapCE_:I

.field m_prefixChars_:Ljava/lang/String;

.field m_prefix_:I

.field m_sizePrim_:[I

.field m_sizeSec_:[I

.field m_sizeTer_:[I

.field m_uchars_:Ljava/lang/String;

.field m_variableTop_:Z


# direct methods
.method constructor <init>()V
    .locals 2

    .line 1122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x80

    new-array v1, v0, [I

    .line 1123
    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizePrim_:[I

    new-array v1, v0, [I

    .line 1124
    iput-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeSec_:[I

    new-array v0, v0, [I

    .line 1125
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeTer_:[I

    const/16 v0, 0x100

    new-array v0, v0, [I

    .line 1126
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    const/4 v0, 0x0

    .line 1127
    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    return-void
.end method

.method constructor <init>(Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;)V
    .locals 1

    .line 1133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1134
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    .line 1135
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 1136
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 1137
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 1138
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 1139
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CEs_:[I

    .line 1140
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 1141
    iget v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    iput v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 1142
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizePrim_:[I

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizePrim_:[I

    .line 1143
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeSec_:[I

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeSec_:[I

    .line 1144
    iget-object v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeTer_:[I

    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeTer_:[I

    .line 1145
    iget-boolean v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_variableTop_:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_variableTop_:Z

    .line 1146
    iget-boolean p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_caseBit_:Z

    iput-boolean p1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_caseBit_:Z

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    const/4 v0, 0x0

    .line 1155
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefixChars_:Ljava/lang/String;

    const/4 v1, 0x0

    .line 1156
    iput v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_prefix_:I

    .line 1157
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_uchars_:Ljava/lang/String;

    .line 1158
    iput-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    .line 1159
    iput v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    .line 1160
    iput v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_CELength_:I

    .line 1161
    iput v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_mapCE_:I

    .line 1162
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizePrim_:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 1163
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeSec_:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 1164
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_sizeTer_:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 1165
    iput-boolean v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_variableTop_:Z

    .line 1166
    iput-boolean v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_caseBit_:Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1189
    :cond_0
    instance-of v0, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    if-eqz v0, :cond_1

    .line 1190
    check-cast p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;

    .line 1191
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v0, v1

    .line 1192
    iget-object v1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_1

    .line 1193
    iget-object p1, p1, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget-object v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {p1, v2, v1, v3, v0}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .locals 2

    .line 1175
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPoints_:Ljava/lang/String;

    iget v1, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$Elements;->m_cPointsOffset_:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1176
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method
