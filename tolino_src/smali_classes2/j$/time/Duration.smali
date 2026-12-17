.class public final Lj$/time/Duration;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# static fields
.field public static final ZERO:Lj$/time/Duration;


# instance fields
.field private final nanos:I

.field private final seconds:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 139
    new-instance v0, Lj$/time/Duration;

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lj$/time/Duration;-><init>(JI)V

    sput-object v0, Lj$/time/Duration;->ZERO:Lj$/time/Duration;

    .line 147
    const-wide/32 v0, 0x3b9aca00

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    .line 151
    nop

    .line 152
    const-string v0, "([-+]?)P(?:([-+]?[0-9]+)D)?(T(?:([-+]?[0-9]+)H)?(?:([-+]?[0-9]+)M)?(?:([-+]?[0-9]+)(?:[.,]([0-9]{0,9}))?S)?)?"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    .line 151
    return-void
.end method

.method private constructor <init>(JI)V
    .locals 0
    .param p1, "seconds"    # J
    .param p3, "nanos"    # I

    .line 516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 517
    iput-wide p1, p0, Lj$/time/Duration;->seconds:J

    .line 518
    iput p3, p0, Lj$/time/Duration;->nanos:I

    .line 519
    return-void
.end method


# virtual methods
.method public compareTo(Lj$/time/Duration;)I
    .locals 4
    .param p1, "otherDuration"    # Lj$/time/Duration;

    .line 1207
    iget-wide v0, p0, Lj$/time/Duration;->seconds:J

    iget-wide v2, p1, Lj$/time/Duration;->seconds:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 1208
    .local v0, "cmp":I
    if-eqz v0, :cond_0

    .line 1209
    return v0

    .line 1211
    :cond_0
    iget v1, p0, Lj$/time/Duration;->nanos:I

    iget v2, p1, Lj$/time/Duration;->nanos:I

    sub-int/2addr v1, v2

    return v1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 133
    check-cast p1, Lj$/time/Duration;

    invoke-virtual {p0, p1}, Lj$/time/Duration;->compareTo(Lj$/time/Duration;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 8
    .param p1, "otherDuration"    # Ljava/lang/Object;

    .line 1225
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 1226
    return v0

    .line 1228
    :cond_0
    instance-of v1, p1, Lj$/time/Duration;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 1229
    move-object v1, p1

    check-cast v1, Lj$/time/Duration;

    .line 1230
    .local v1, "other":Lj$/time/Duration;
    iget-wide v3, p0, Lj$/time/Duration;->seconds:J

    iget-wide v5, v1, Lj$/time/Duration;->seconds:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_1

    iget v3, p0, Lj$/time/Duration;->nanos:I

    iget v4, v1, Lj$/time/Duration;->nanos:I

    if-ne v3, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1233
    .end local v1    # "other":Lj$/time/Duration;
    :cond_2
    return v2
.end method

.method public hashCode()I
    .locals 4

    .line 1243
    iget-wide v0, p0, Lj$/time/Duration;->seconds:J

    const/16 v2, 0x20

    ushr-long v2, v0, v2

    xor-long/2addr v0, v2

    long-to-int v1, v0

    iget v0, p0, Lj$/time/Duration;->nanos:I

    mul-int/lit8 v0, v0, 0x33

    add-int/2addr v1, v0

    return v1
.end method

.method public toMillis()J
    .locals 4

    .line 1175
    iget-wide v0, p0, Lj$/time/Duration;->seconds:J

    const-wide/16 v2, 0x3e8

    invoke-static {v0, v1, v2, v3}, Lj$/$r8$backportedMethods$utility$Math$2$multiplyExactLong;->multiplyExact(JJ)J

    move-result-wide v0

    .line 1176
    .local v0, "millis":J
    iget v2, p0, Lj$/time/Duration;->nanos:I

    const v3, 0xf4240

    div-int/2addr v2, v3

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lj$/$r8$backportedMethods$utility$Math$2$addExactLong;->addExact(JJ)J

    move-result-wide v0

    .line 1177
    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    .line 1271
    sget-object v0, Lj$/time/Duration;->ZERO:Lj$/time/Duration;

    if-ne p0, v0, :cond_0

    .line 1272
    const-string v0, "PT0S"

    return-object v0

    .line 1274
    :cond_0
    iget-wide v0, p0, Lj$/time/Duration;->seconds:J

    const-wide/16 v2, 0xe10

    div-long v4, v0, v2

    .line 1275
    .local v4, "hours":J
    rem-long v2, v0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    long-to-int v3, v2

    .line 1276
    .local v3, "minutes":I
    rem-long/2addr v0, v6

    long-to-int v1, v0

    .line 1277
    .local v1, "secs":I
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v2, 0x18

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1278
    .local v0, "buf":Ljava/lang/StringBuilder;
    const-string v2, "PT"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1279
    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_1

    .line 1280
    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0x48

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1282
    :cond_1
    if-eqz v3, :cond_2

    .line 1283
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x4d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1285
    :cond_2
    if-nez v1, :cond_3

    iget v2, p0, Lj$/time/Duration;->nanos:I

    if-nez v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v6, 0x2

    if-le v2, v6, :cond_3

    .line 1286
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1288
    :cond_3
    if-gez v1, :cond_5

    iget v2, p0, Lj$/time/Duration;->nanos:I

    if-lez v2, :cond_5

    .line 1289
    const/4 v2, -0x1

    if-ne v1, v2, :cond_4

    .line 1290
    const-string v2, "-0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1292
    :cond_4
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1295
    :cond_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1297
    :goto_0
    iget v2, p0, Lj$/time/Duration;->nanos:I

    if-lez v2, :cond_8

    .line 1298
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    .line 1299
    .local v2, "pos":I
    if-gez v1, :cond_6

    .line 1300
    iget v6, p0, Lj$/time/Duration;->nanos:I

    int-to-long v6, v6

    const-wide/32 v8, 0x77359400

    sub-long/2addr v8, v6

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1302
    :cond_6
    iget v6, p0, Lj$/time/Duration;->nanos:I

    int-to-long v6, v6

    const-wide/32 v8, 0x3b9aca00

    add-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1304
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    const/16 v7, 0x30

    if-ne v6, v7, :cond_7

    .line 1305
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_1

    .line 1307
    :cond_7
    const/16 v6, 0x2e

    invoke-virtual {v0, v2, v6}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1309
    .end local v2    # "pos":I
    :cond_8
    const/16 v2, 0x53

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1310
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
