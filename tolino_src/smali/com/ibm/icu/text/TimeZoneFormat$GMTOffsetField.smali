.class Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;
.super Ljava/lang/Object;
.source "TimeZoneFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/TimeZoneFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GMTOffsetField"
.end annotation


# instance fields
.field final _type:C

.field final _width:I


# direct methods
.method constructor <init>(CI)V
    .locals 0

    .line 1417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1418
    iput-char p1, p0, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->_type:C

    .line 1419
    iput p2, p0, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->_width:I

    return-void
.end method

.method static isValid(CI)Z
    .locals 4

    const/16 v0, 0x48

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p0, v0, :cond_2

    const/16 v0, 0x6d

    if-eq p0, v0, :cond_0

    const/16 v0, 0x73

    if-eq p0, v0, :cond_0

    return v2

    :cond_0
    if-ne p1, v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2

    :cond_2
    if-eq p1, v3, :cond_3

    if-ne p1, v1, :cond_4

    :cond_3
    const/4 v2, 0x1

    :cond_4
    return v2
.end method


# virtual methods
.method getType()C
    .locals 1

    .line 1423
    iget-char v0, p0, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->_type:C

    return v0
.end method

.method getWidth()I
    .locals 1

    .line 1427
    iget v0, p0, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->_width:I

    return v0
.end method
