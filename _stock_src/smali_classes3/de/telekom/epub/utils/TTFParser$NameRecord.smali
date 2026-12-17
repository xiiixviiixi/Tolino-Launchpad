.class Lde/telekom/epub/utils/TTFParser$NameRecord;
.super Ljava/lang/Object;
.source "TTFParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/TTFParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NameRecord"
.end annotation


# instance fields
.field encodingID:I

.field languageID:I

.field nameID:I

.field platformID:I

.field stringLength:I

.field stringOffset:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/utils/TTFParser$1;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Lde/telekom/epub/utils/TTFParser$NameRecord;-><init>()V

    return-void
.end method
