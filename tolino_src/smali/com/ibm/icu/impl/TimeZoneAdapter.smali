.class public Lcom/ibm/icu/impl/TimeZoneAdapter;
.super Ljava/util/TimeZone;
.source "TimeZoneAdapter.java"

# interfaces
.implements Lj$/$r8$backportedMethods$utility$TimeZone$toZoneId$dispatchInterface;


# static fields
.field static final serialVersionUID:J = -0x1c4fcadfcee9017dL


# instance fields
.field private zone:Lcom/ibm/icu/util/TimeZone;


# direct methods
.method public constructor <init>(Lcom/ibm/icu/util/TimeZone;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/util/TimeZone;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    .line 61
    invoke-virtual {p1}, Lcom/ibm/icu/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/TimeZone;->setID(Ljava/lang/String;)V

    return-void
.end method

.method public static wrap(Lcom/ibm/icu/util/TimeZone;)Ljava/util/TimeZone;
    .locals 1

    .line 46
    new-instance v0, Lcom/ibm/icu/impl/TimeZoneAdapter;

    invoke-direct {v0, p0}, Lcom/ibm/icu/impl/TimeZoneAdapter;-><init>(Lcom/ibm/icu/util/TimeZone;)V

    return-object v0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .line 120
    new-instance v0, Lcom/ibm/icu/impl/TimeZoneAdapter;

    iget-object v1, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v1}, Lcom/ibm/icu/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/util/TimeZone;

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/TimeZoneAdapter;-><init>(Lcom/ibm/icu/util/TimeZone;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 134
    instance-of v0, p1, Lcom/ibm/icu/impl/TimeZoneAdapter;

    if-eqz v0, :cond_0

    .line 135
    check-cast p1, Lcom/ibm/icu/impl/TimeZoneAdapter;

    iget-object p1, p1, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/TimeZone;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getOffset(IIIIII)I
    .locals 7

    .line 85
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/ibm/icu/util/TimeZone;->getOffset(IIIIII)I

    move-result p1

    return p1
.end method

.method public getRawOffset()I
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result v0

    return v0
.end method

.method public hasSameRules(Ljava/util/TimeZone;)Z
    .locals 1

    .line 76
    instance-of v0, p1, Lcom/ibm/icu/impl/TimeZoneAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    check-cast p1, Lcom/ibm/icu/impl/TimeZoneAdapter;

    iget-object p1, p1, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/TimeZone;->hasSameRules(Lcom/ibm/icu/util/TimeZone;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public declared-synchronized hashCode()I
    .locals 1

    monitor-enter p0

    .line 127
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0}, Lcom/ibm/icu/util/TimeZone;->hashCode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public inDaylightTime(Ljava/util/Date;)Z
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result p1

    return p1
.end method

.method public setID(Ljava/lang/String;)V
    .locals 1

    .line 68
    invoke-super {p0, p1}, Ljava/util/TimeZone;->setID(Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/TimeZone;->setID(Ljava/lang/String;)V

    return-void
.end method

.method public setRawOffset(I)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/TimeZone;->setRawOffset(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TimeZoneAdapter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic toZoneId()Lj$/time/ZoneId;
    .locals 1

    invoke-static {p0}, Lj$/util/DesugarTimeZone;->toZoneId(Ljava/util/TimeZone;)Lj$/time/ZoneId;

    move-result-object v0

    return-object v0
.end method

.method public synthetic toZoneId()Ljava/time/ZoneId;
    .locals 1

    invoke-virtual {p0}, Lcom/ibm/icu/impl/TimeZoneAdapter;->toZoneId()Lj$/time/ZoneId;

    move-result-object v0

    invoke-static {v0}, Lj$/time/TimeConversions;->convert(Lj$/time/ZoneId;)Ljava/time/ZoneId;

    move-result-object v0

    return-object v0
.end method

.method public unwrap()Lcom/ibm/icu/util/TimeZone;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    return-object v0
.end method

.method public useDaylightTime()Z
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/ibm/icu/impl/TimeZoneAdapter;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0}, Lcom/ibm/icu/util/TimeZone;->useDaylightTime()Z

    move-result v0

    return v0
.end method
