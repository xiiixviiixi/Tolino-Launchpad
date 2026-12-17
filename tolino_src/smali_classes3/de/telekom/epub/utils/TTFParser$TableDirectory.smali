.class Lde/telekom/epub/utils/TTFParser$TableDirectory;
.super Ljava/lang/Object;
.source "TTFParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/TTFParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TableDirectory"
.end annotation


# instance fields
.field checkSum:I

.field length:I

.field name:Ljava/lang/String;

.field offset:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/utils/TTFParser$1;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lde/telekom/epub/utils/TTFParser$TableDirectory;-><init>()V

    return-void
.end method
