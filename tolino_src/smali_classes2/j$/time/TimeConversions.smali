.class public Lj$/time/TimeConversions;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static convert(Lj$/time/ZoneId;)Ljava/time/ZoneId;
    .locals 1
    .param p0, "zoneId"    # Lj$/time/ZoneId;

    .line 46
    if-nez p0, :cond_0

    .line 47
    const/4 v0, 0x0

    return-object v0

    .line 49
    :cond_0
    invoke-virtual {p0}, Lj$/time/ZoneId;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v0

    return-object v0
.end method
