.class public Lde/telekom/epub/dom/rmsdk/util/LocationHelper;
.super Ljava/lang/Object;
.source "LocationHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Z
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-static {p0, p1, p2, v0}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Z)Z

    move-result p0

    return p0
.end method

.method public static isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Z)Z
    .locals 4

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    .line 36
    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 37
    check-cast p0, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 38
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 40
    invoke-virtual {p0, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p0

    .line 41
    invoke-virtual {p1, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p1

    const/4 p2, 0x1

    if-eqz p0, :cond_5

    if-ne p0, p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_5

    if-ne p1, p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    const/4 v1, -0x2

    const/4 v2, 0x2

    const/4 v3, -0x1

    if-eq p0, v3, :cond_2

    if-ne p0, v1, :cond_3

    :cond_2
    if-eq p1, v2, :cond_5

    if-ne p1, v0, :cond_3

    goto :goto_0

    :cond_3
    if-eqz p3, :cond_6

    if-eq p0, v2, :cond_4

    if-ne p0, v0, :cond_6

    :cond_4
    if-eq p1, v3, :cond_5

    if-ne p1, v1, :cond_6

    :cond_5
    :goto_0
    return p2

    :cond_6
    const/4 p0, 0x0

    return p0
.end method
