.class public final Lcom/ibm/icu/util/EthiopicCalendar;
.super Lcom/ibm/icu/util/CECalendar;
.source "EthiopicCalendar.java"


# static fields
.field private static final AMETE_ALEM:I = 0x0

.field private static final AMETE_ALEM_ERA:I = 0x1

.field private static final AMETE_MIHRET:I = 0x1

.field private static final AMETE_MIHRET_DELTA:I = 0x157c

.field private static final AMETE_MIHRET_ERA:I = 0x0

.field public static final GENBOT:I = 0x8

.field public static final HAMLE:I = 0xa

.field public static final HEDAR:I = 0x2

.field private static final JD_EPOCH_OFFSET_AMETE_MIHRET:I = 0x1a4dd0

.field public static final MEGABIT:I = 0x6

.field public static final MESKEREM:I = 0x0

.field public static final MIAZIA:I = 0x7

.field public static final NEHASSE:I = 0xb

.field public static final PAGUMEN:I = 0xc

.field public static final SENE:I = 0x9

.field public static final TAHSAS:I = 0x3

.field public static final TEKEMT:I = 0x1

.field public static final TER:I = 0x4

.field public static final YEKATIT:I = 0x5

.field private static final serialVersionUID:J = -0x21d746fbfcf8d998L


# instance fields
.field private eraType:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 153
    invoke-direct {p0}, Lcom/ibm/icu/util/CECalendar;-><init>()V

    const/4 v0, 0x0

    .line 145
    iput v0, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 224
    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/util/CECalendar;-><init>(III)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 0

    .line 254
    invoke-direct/range {p0 .. p6}, Lcom/ibm/icu/util/CECalendar;-><init>(IIIIII)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/TimeZone;)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lcom/ibm/icu/util/CECalendar;-><init>(Lcom/ibm/icu/util/TimeZone;)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V
    .locals 0

    .line 210
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/CECalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/TimeZone;Ljava/util/Locale;)V
    .locals 0

    .line 198
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/CECalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Ljava/util/Locale;)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/ULocale;)V
    .locals 0

    .line 186
    invoke-direct {p0, p1}, Lcom/ibm/icu/util/CECalendar;-><init>(Lcom/ibm/icu/util/ULocale;)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(Ljava/util/Date;)V
    .locals 0

    .line 235
    invoke-direct {p0, p1}, Lcom/ibm/icu/util/CECalendar;-><init>(Ljava/util/Date;)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public constructor <init>(Ljava/util/Locale;)V
    .locals 0

    .line 175
    invoke-direct {p0, p1}, Lcom/ibm/icu/util/CECalendar;-><init>(Ljava/util/Locale;)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method

.method public static EthiopicToJD(JII)I
    .locals 1

    const v0, 0x1a4dd0

    .line 386
    invoke-static {p0, p1, p2, p3, v0}, Lcom/ibm/icu/util/EthiopicCalendar;->ceToJD(JIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method protected getJDEpochOffset()I
    .locals 1

    const v0, 0x1a4dd0

    return v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 263
    invoke-virtual {p0}, Lcom/ibm/icu/util/EthiopicCalendar;->isAmeteAlemEra()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ethiopic-amete-alem"

    return-object v0

    :cond_0
    const-string v0, "ethiopic"

    return-object v0
.end method

.method protected handleComputeFields(I)V
    .locals 6

    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 323
    invoke-virtual {p0}, Lcom/ibm/icu/util/EthiopicCalendar;->getJDEpochOffset()I

    move-result v1

    invoke-static {p1, v1, v0}, Lcom/ibm/icu/util/EthiopicCalendar;->jdToCE(II[I)V

    .line 329
    invoke-virtual {p0}, Lcom/ibm/icu/util/EthiopicCalendar;->isAmeteAlemEra()Z

    move-result p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 331
    aget p1, v0, v2

    :goto_0
    add-int/lit16 p1, p1, 0x157c

    const/4 v3, 0x0

    goto :goto_1

    .line 333
    :cond_0
    aget p1, v0, v2

    if-lez p1, :cond_1

    .line 335
    aget p1, v0, v2

    const/4 v3, 0x1

    goto :goto_1

    .line 338
    :cond_1
    aget p1, v0, v2

    goto :goto_0

    :goto_1
    const/16 v4, 0x13

    .line 342
    aget v5, v0, v2

    invoke-virtual {p0, v4, v5}, Lcom/ibm/icu/util/EthiopicCalendar;->internalSet(II)V

    .line 343
    invoke-virtual {p0, v2, v3}, Lcom/ibm/icu/util/EthiopicCalendar;->internalSet(II)V

    .line 344
    invoke-virtual {p0, v1, p1}, Lcom/ibm/icu/util/EthiopicCalendar;->internalSet(II)V

    .line 345
    aget p1, v0, v1

    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Lcom/ibm/icu/util/EthiopicCalendar;->internalSet(II)V

    const/4 p1, 0x5

    .line 346
    aget v3, v0, v2

    invoke-virtual {p0, p1, v3}, Lcom/ibm/icu/util/EthiopicCalendar;->internalSet(II)V

    const/4 p1, 0x6

    .line 347
    aget v1, v0, v1

    mul-int/lit8 v1, v1, 0x1e

    aget v0, v0, v2

    add-int/2addr v1, v0

    invoke-virtual {p0, p1, v1}, Lcom/ibm/icu/util/EthiopicCalendar;->internalSet(II)V

    return-void
.end method

.method protected handleGetExtendedYear()I
    .locals 3

    const/16 v0, 0x13

    const/4 v1, 0x1

    .line 298
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/EthiopicCalendar;->newerField(II)I

    move-result v2

    if-ne v2, v0, :cond_0

    .line 299
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/EthiopicCalendar;->internalGet(II)I

    move-result v0

    goto :goto_1

    .line 300
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/EthiopicCalendar;->isAmeteAlemEra()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x157d

    .line 301
    invoke-virtual {p0, v1, v0}, Lcom/ibm/icu/util/EthiopicCalendar;->internalGet(II)I

    move-result v0

    :goto_0
    add-int/lit16 v0, v0, -0x157c

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 305
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/EthiopicCalendar;->internalGet(II)I

    move-result v0

    if-ne v0, v1, :cond_2

    .line 307
    invoke-virtual {p0, v1, v1}, Lcom/ibm/icu/util/EthiopicCalendar;->internalGet(II)I

    move-result v0

    goto :goto_1

    .line 309
    :cond_2
    invoke-virtual {p0, v1, v1}, Lcom/ibm/icu/util/EthiopicCalendar;->internalGet(II)I

    move-result v0

    goto :goto_0

    :goto_1
    return v0
.end method

.method protected handleGetLimit(II)I
    .locals 1

    .line 356
    invoke-virtual {p0}, Lcom/ibm/icu/util/EthiopicCalendar;->isAmeteAlemEra()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 359
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/ibm/icu/util/CECalendar;->handleGetLimit(II)I

    move-result p1

    return p1
.end method

.method public isAmeteAlemEra()Z
    .locals 2

    .line 286
    iget v0, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public setAmeteAlemEra(Z)V
    .locals 0

    .line 276
    iput p1, p0, Lcom/ibm/icu/util/EthiopicCalendar;->eraType:I

    return-void
.end method
