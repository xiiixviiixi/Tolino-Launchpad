.class Lde/telekom/epub/utils/TTFParser$NameTableHeader;
.super Ljava/lang/Object;
.source "TTFParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/TTFParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NameTableHeader"
.end annotation


# instance fields
.field fSelector:I

.field nRCount:I

.field storageOffset:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/utils/TTFParser$1;)V
    .locals 0

    .line 143
    invoke-direct {p0}, Lde/telekom/epub/utils/TTFParser$NameTableHeader;-><init>()V

    return-void
.end method
