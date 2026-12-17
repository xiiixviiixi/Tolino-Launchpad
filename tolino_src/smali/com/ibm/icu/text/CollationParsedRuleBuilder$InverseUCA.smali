.class Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;
.super Ljava/lang/Object;
.source "CollationParsedRuleBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollationParsedRuleBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "InverseUCA"
.end annotation


# instance fields
.field m_UCA_version_:Lcom/ibm/icu/util/VersionInfo;

.field m_continuations_:[C

.field m_table_:[I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private compareCEs(IIII)I
    .locals 3

    .line 140
    invoke-static {p2}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 145
    :goto_0
    invoke-static {p4}, Lcom/ibm/icu/text/RuleBasedCollator;->isContinuation(I)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p4, 0x0

    :goto_1
    if-ne p1, p3, :cond_2

    if-ne p2, p4, :cond_2

    return v1

    :cond_2
    const/high16 v0, -0x10000

    and-int v1, p1, v0

    and-int v2, p2, v0

    ushr-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    and-int v2, p3, v0

    and-int/2addr v0, p4

    ushr-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v2

    if-ne v1, v0, :cond_4

    const v0, 0xff00

    and-int v1, p1, v0

    and-int v2, p2, v0

    shr-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    and-int v2, p3, v0

    and-int/2addr v0, p4

    shr-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v2

    if-ne v1, v0, :cond_3

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    and-int/lit16 p2, p2, 0xff

    or-int/2addr p1, p2

    and-int/lit16 p2, p3, 0xff

    shl-int/lit8 p2, p2, 0x8

    and-int/lit16 p3, p4, 0xff

    or-int/2addr p2, p3

    .line 163
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result p1

    return p1

    .line 165
    :cond_3
    invoke-static {v1, v0}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result p1

    return p1

    .line 168
    :cond_4
    invoke-static {v1, v0}, Lcom/ibm/icu/impl/Utility;->compareUnsigned(II)I

    move-result p1

    return p1
.end method

.method private final getInverseNext(Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;I)I
    .locals 6

    .line 357
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 358
    iget v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 359
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->findInverseCE(II)I

    move-result v2

    if-gez v2, :cond_0

    const/4 p1, -0x1

    return p1

    .line 365
    :cond_0
    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v3

    aget v3, v3, p2

    and-int/2addr v0, v3

    .line 366
    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v3

    aget v3, v3, p2

    and-int/2addr v1, v3

    move v3, v0

    move v4, v1

    .line 372
    :goto_0
    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v5

    aget v5, v5, p2

    and-int/2addr v5, v3

    if-ne v5, v0, :cond_1

    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v5

    aget v5, v5, p2

    and-int/2addr v5, v4

    if-ne v5, v1, :cond_1

    .line 373
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_table_:[I

    add-int/lit8 v2, v2, 0x1

    mul-int/lit8 v4, v2, 0x3

    aget v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    .line 374
    aget v4, v3, v4

    move v3, v5

    goto :goto_0

    .line 377
    :cond_1
    iput v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    .line 378
    iput v4, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextContCE_:I

    return v2
.end method


# virtual methods
.method findInverseCE(II)I
    .locals 6

    .line 183
    iget-object v0, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_table_:[I

    array-length v0, v0

    div-int/lit8 v0, v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    add-int/lit8 v3, v0, -0x1

    if-ge v1, v3, :cond_1

    add-int v2, v0, v1

    shr-int/lit8 v2, v2, 0x1

    .line 188
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_table_:[I

    mul-int/lit8 v4, v2, 0x3

    aget v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    .line 189
    aget v3, v3, v4

    .line 190
    invoke-direct {p0, v5, v3, p1, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->compareCEs(IIII)I

    move-result v3

    if-lez v3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    if-gez v3, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    return v2
.end method

.method final getCEStrengthDifference(IIII)I
    .locals 3

    const/4 v0, 0x2

    .line 131
    :goto_0
    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v1

    aget v1, v1, v0

    and-int/2addr v1, p3

    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v2

    aget v2, v2, v0

    and-int/2addr v2, p1

    if-ne v1, v2, :cond_0

    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v1

    aget v1, v1, v0

    and-int/2addr v1, p4

    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v2

    aget v2, v2, v0

    and-int/2addr v2, p2

    if-eq v1, v2, :cond_1

    :cond_0
    if-eqz v0, :cond_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method getInverseGapPositions(Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 216
    iget-object v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_first_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    .line 217
    iget v1, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x3

    if-ge v3, v6, :cond_0

    .line 220
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    mul-int/lit8 v7, v3, 0x3

    aput v2, v6, v7

    .line 221
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    add-int/lit8 v8, v7, 0x1

    aput v2, v6, v8

    .line 222
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    add-int/lit8 v9, v7, 0x2

    aput v2, v6, v9

    .line 223
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    aput v2, v6, v7

    .line 224
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    aput v2, v6, v8

    .line 225
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    aput v2, v6, v9

    .line 226
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_numStr_:[I

    aput v2, v6, v3

    .line 227
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_fStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    aput-object v5, v6, v3

    .line 228
    iget-object v6, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_lStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    aput-object v5, v6, v3

    .line 229
    iget-object v5, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 232
    :cond_0
    iget v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    ushr-int/lit8 v3, v3, 0x18

    sget-object v7, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget v7, v7, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MIN_:I

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-lt v3, v7, :cond_1

    iget v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    ushr-int/lit8 v3, v3, 0x18

    sget-object v7, Lcom/ibm/icu/text/RuleBasedCollator;->UCA_CONSTANTS_:Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;

    iget v7, v7, Lcom/ibm/icu/text/RuleBasedCollator$UCAConstants;->PRIMARY_IMPLICIT_MAX_:I

    if-gt v3, v7, :cond_1

    .line 235
    iget-object v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aput v2, v0, v2

    .line 236
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 237
    iget v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 238
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v4

    aput v4, v3, v2

    .line 239
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v0, v1, v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v4

    aput v4, v3, v9

    .line 240
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v0, v1, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v4

    aput v4, v3, v8

    const/high16 v3, -0x10000

    and-int/2addr v0, v3

    and-int/2addr v1, v3

    ushr-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 243
    sget-object v1, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    sget-object v4, Lcom/ibm/icu/text/RuleBasedCollator;->impCEGen_:Lcom/ibm/icu/impl/ImplicitCEGenerator;

    invoke-virtual {v4, v0}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getRawFromImplicit(I)I

    move-result v0

    add-int/2addr v0, v9

    invoke-virtual {v1, v0}, Lcom/ibm/icu/impl/ImplicitCEGenerator;->getImplicitFromRaw(I)I

    move-result v0

    and-int v1, v0, v3

    or-int/lit16 v1, v1, 0x505

    shl-int/lit8 v0, v0, 0x10

    and-int/2addr v0, v3

    or-int/lit16 v0, v0, 0xc0

    .line 265
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    invoke-static {v1, v0, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v4

    aput v4, v3, v2

    .line 266
    iget-object v2, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    invoke-static {v1, v0, v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v3

    aput v3, v2, v9

    .line 267
    iget-object p1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    invoke-static {v1, v0, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v0

    aput v0, p1, v8

    goto/16 :goto_4

    .line 268
    :cond_1
    iget-boolean v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_indirect_:Z

    if-ne v3, v9, :cond_2

    iget v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    if-eqz v3, :cond_2

    .line 270
    iget-object v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aput v2, v0, v2

    .line 271
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 272
    iget v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 273
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v4

    aput v4, v3, v2

    .line 274
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v0, v1, v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v4

    aput v4, v3, v9

    .line 275
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v0, v1, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v0

    aput v0, v3, v8

    .line 276
    iget v0, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextCE_:I

    .line 277
    iget v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_nextContCE_:I

    .line 278
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v4

    aput v4, v3, v2

    .line 279
    iget-object v2, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    invoke-static {v0, v1, v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v3

    aput v3, v2, v9

    .line 280
    iget-object p1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    invoke-static {v0, v1, v8}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v0

    aput v0, p1, v8

    goto/16 :goto_4

    :cond_2
    :goto_1
    if-ge v1, v6, :cond_4

    .line 284
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    invoke-direct {p0, p1, v1}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->getInverseNext(Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;I)I

    move-result v7

    aput v7, v3, v1

    .line 286
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aget v3, v3, v1

    if-ltz v3, :cond_3

    .line 287
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_fStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    aput-object v0, v3, v1

    goto :goto_2

    .line 292
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Internal program error"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_2
    if-eqz v0, :cond_6

    .line 296
    iget v3, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    if-lt v3, v1, :cond_6

    if-ge v1, v6, :cond_5

    .line 298
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_lStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    aput-object v0, v3, v1

    .line 300
    :cond_5
    iget-object v0, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_next_:Lcom/ibm/icu/text/CollationRuleParser$Token;

    goto :goto_2

    :cond_6
    if-ge v1, v8, :cond_7

    .line 305
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aget v3, v3, v1

    iget-object v7, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    add-int/lit8 v10, v1, 0x1

    aget v7, v7, v10

    if-ne v3, v7, :cond_7

    .line 306
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_fStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    iget-object v7, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_fStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    aget-object v7, v7, v10

    aput-object v7, v3, v1

    .line 307
    iget-object v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_fStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    aput-object v5, v1, v10

    .line 308
    iget-object v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_lStrToken_:[Lcom/ibm/icu/text/CollationRuleParser$Token;

    aput-object v5, v1, v10

    .line 309
    iget-object v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aput v4, v1, v10

    :cond_7
    if-eqz v0, :cond_8

    .line 313
    iget v1, v0, Lcom/ibm/icu/text/CollationRuleParser$Token;->m_strength_:I

    goto :goto_1

    :cond_8
    const/4 v0, 0x0

    :goto_3
    if-ge v0, v6, :cond_a

    .line 319
    iget-object v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_pos_:[I

    aget v1, v1, v0

    if-ltz v1, :cond_9

    .line 321
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_table_:[I

    mul-int/lit8 v1, v1, 0x3

    aget v4, v3, v1

    add-int/2addr v1, v9

    .line 322
    aget v1, v3, v1

    .line 323
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    mul-int/lit8 v5, v0, 0x3

    invoke-static {v4, v1, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v7

    aput v7, v3, v5

    .line 325
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    add-int/lit8 v7, v5, 0x1

    invoke-static {v4, v1, v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v8

    aput v8, v3, v7

    .line 327
    iget-object v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsHi_:[I

    add-int/lit8 v8, v5, 0x2

    and-int/lit8 v4, v4, 0x3f

    shl-int/lit8 v4, v4, 0x18

    and-int/lit8 v1, v1, 0x3f

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v1, v4

    aput v1, v3, v8

    .line 332
    iget v1, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseCE_:I

    .line 333
    iget v3, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_baseContCE_:I

    .line 335
    iget-object v4, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v1, v3, v2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v10

    aput v10, v4, v5

    .line 337
    iget-object v4, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    invoke-static {v1, v3, v9}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$100(III)I

    move-result v5

    aput v5, v4, v7

    .line 339
    iget-object v4, p1, Lcom/ibm/icu/text/CollationRuleParser$TokenListHeader;->m_gapsLo_:[I

    and-int/lit8 v1, v1, 0x3f

    shl-int/lit8 v1, v1, 0x18

    and-int/lit8 v3, v3, 0x3f

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v1, v3

    aput v1, v4, v8

    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_a
    :goto_4
    return-void
.end method

.method final getInversePrevCE(III[I)I
    .locals 6

    .line 102
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->findInverseCE(II)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    const/4 p1, -0x1

    .line 105
    aput p1, p4, v1

    return p1

    .line 109
    :cond_0
    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v2

    aget v2, v2, p3

    and-int/2addr p1, v2

    .line 110
    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v2

    aget v2, v2, p3

    and-int/2addr p2, v2

    .line 112
    aput p1, p4, v1

    const/4 v2, 0x1

    .line 113
    aput p2, p4, v2

    .line 117
    :goto_0
    aget v3, p4, v1

    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v4

    aget v4, v4, p3

    and-int/2addr v3, v4

    if-ne v3, p1, :cond_1

    aget v3, p4, v2

    invoke-static {}, Lcom/ibm/icu/text/CollationParsedRuleBuilder;->access$000()[I

    move-result-object v4

    aget v4, v4, p3

    and-int/2addr v3, v4

    if-ne v3, p2, :cond_1

    if-lez v0, :cond_1

    .line 121
    iget-object v3, p0, Lcom/ibm/icu/text/CollationParsedRuleBuilder$InverseUCA;->m_table_:[I

    add-int/lit8 v0, v0, -0x1

    mul-int/lit8 v4, v0, 0x3

    aget v5, v3, v4

    aput v5, p4, v1

    add-int/2addr v4, v2

    .line 122
    aget v3, v3, v4

    aput v3, p4, v2

    goto :goto_0

    :cond_1
    return v0
.end method
