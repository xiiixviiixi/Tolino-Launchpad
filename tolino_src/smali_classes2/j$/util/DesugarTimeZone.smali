.class public Lj$/util/DesugarTimeZone;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    .locals 1
    .param p0, "ID"    # Ljava/lang/String;

    .line 148
    invoke-static {p0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    return-object v0
.end method

.method public static toZoneId(Ljava/util/TimeZone;)Lj$/time/ZoneId;
    .locals 2
    .param p0, "zone"    # Ljava/util/TimeZone;

    .line 180
    invoke-virtual {p0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    .line 190
    .local v0, "id":Ljava/lang/String;
    sget-object v1, Lj$/time/ZoneId;->SHORT_IDS:Ljava/util/Map;

    invoke-static {v0, v1}, Lj$/time/ZoneId;->of(Ljava/lang/String;Ljava/util/Map;)Lj$/time/ZoneId;

    move-result-object v1

    return-object v1
.end method
