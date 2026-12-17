.class final Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;
.super Ljava/lang/Object;
.source "RuleBasedCollator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/RuleBasedCollator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LeadByteConstants"
.end annotation


# static fields
.field private static final DATA_MASK_FOR_INDEX:I = 0x8000

.field private static final EMPTY_INT_ARRAY:[I


# instance fields
.field private LEAD_BYTE_TO_SCRIPTS_DATA:[B

.field private LEAD_BYTE_TO_SCRIPTS_INDEX:[I

.field private SCRIPT_TO_LEAD_BYTES_DATA:[B

.field private SCRIPT_TO_LEAD_BYTES_INDEX:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private serializedSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    .line 1651
    sput-object v0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->EMPTY_INT_ARRAY:[I

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 1661
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1653
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->serializedSize:I

    return-void
.end method

.method static synthetic access$100()[I
    .locals 1

    .line 1649
    sget-object v0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->EMPTY_INT_ARRAY:[I

    return-object v0
.end method

.method private static readShort([BI)I
    .locals 1

    mul-int/lit8 p1, p1, 0x2

    .line 1770
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method getLeadBytesForReorderCode(I)[I
    .locals 5

    .line 1744
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_INDEX:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1745
    sget-object p1, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->EMPTY_INT_ARRAY:[I

    return-object p1

    .line 1747
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_INDEX:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_1

    .line 1750
    sget-object p1, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->EMPTY_INT_ARRAY:[I

    return-object p1

    :cond_1
    const v0, 0x8000

    and-int v1, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v0, :cond_2

    new-array v0, v3, [I

    const v1, -0x8001

    and-int/2addr p1, v1

    aput p1, v0, v2

    goto :goto_1

    .line 1758
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_DATA:[B

    invoke-static {v0, p1}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->readShort([BI)I

    move-result v0

    add-int/2addr p1, v3

    .line 1761
    new-array v1, v0, [I

    :goto_0
    if-ge v2, v0, :cond_3

    .line 1763
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_DATA:[B

    invoke-static {v4, p1}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->readShort([BI)I

    move-result v4

    aput v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr p1, v3

    goto :goto_0

    :cond_3
    move-object v0, v1

    :goto_1
    return-object v0
.end method

.method getReorderCodesForLeadByte(I)[I
    .locals 5

    .line 1720
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->LEAD_BYTE_TO_SCRIPTS_INDEX:[I

    array-length v1, v0

    if-lt p1, v1, :cond_0

    .line 1721
    sget-object p1, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->EMPTY_INT_ARRAY:[I

    return-object p1

    .line 1723
    :cond_0
    aget p1, v0, p1

    if-nez p1, :cond_1

    .line 1725
    sget-object p1, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->EMPTY_INT_ARRAY:[I

    return-object p1

    :cond_1
    const v0, 0x8000

    and-int v1, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v0, :cond_2

    new-array v0, v3, [I

    const v1, -0x8001

    and-int/2addr p1, v1

    aput p1, v0, v2

    goto :goto_1

    .line 1732
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->LEAD_BYTE_TO_SCRIPTS_DATA:[B

    invoke-static {v0, p1}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->readShort([BI)I

    move-result v0

    add-int/2addr p1, v3

    .line 1735
    new-array v1, v0, [I

    :goto_0
    if-ge v2, v0, :cond_3

    .line 1737
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->LEAD_BYTE_TO_SCRIPTS_DATA:[B

    invoke-static {v4, p1}, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->readShort([BI)I

    move-result v4

    aput v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr p1, v3

    goto :goto_0

    :cond_3
    move-object v0, v1

    :goto_1
    return-object v0
.end method

.method getSerializedDataSize()I
    .locals 1

    .line 1716
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->serializedSize:I

    return v0
.end method

.method read(Ljava/io/DataInputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1670
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v0

    .line 1672
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v1

    .line 1674
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_INDEX:Ljava/util/Map;

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x0

    :goto_0
    const v5, 0xffff

    if-ge v4, v0, :cond_0

    .line 1677
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v6

    add-int/lit8 v3, v3, 0x2

    .line 1679
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v7

    and-int/2addr v5, v7

    add-int/lit8 v3, v3, 0x2

    .line 1685
    iget-object v7, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_INDEX:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    mul-int/lit8 v1, v1, 0x2

    .line 1688
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_DATA:[B

    .line 1689
    array-length v1, v0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 1690
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->SCRIPT_TO_LEAD_BYTES_DATA:[B

    array-length v0, v0

    add-int/2addr v3, v0

    .line 1693
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v0

    add-int/lit8 v3, v3, 0x2

    .line 1695
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v1

    add-int/lit8 v3, v3, 0x2

    .line 1697
    new-array v4, v0, [I

    iput-object v4, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->LEAD_BYTE_TO_SCRIPTS_INDEX:[I

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_1

    .line 1700
    iget-object v6, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->LEAD_BYTE_TO_SCRIPTS_INDEX:[I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v7

    and-int/2addr v7, v5

    aput v7, v6, v4

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    mul-int/lit8 v1, v1, 0x2

    .line 1708
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->LEAD_BYTE_TO_SCRIPTS_DATA:[B

    .line 1709
    array-length v1, v0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 1710
    iget-object p1, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->LEAD_BYTE_TO_SCRIPTS_DATA:[B

    array-length p1, p1

    add-int/2addr v3, p1

    .line 1712
    iput v3, p0, Lcom/ibm/icu/text/RuleBasedCollator$LeadByteConstants;->serializedSize:I

    return-void
.end method
