.class public final enum Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;
.super Ljava/lang/Enum;
.source "EpubParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/EpubParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EpubVersion"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

.field public static final enum EPUB_2:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

.field public static final enum EPUB_3:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

.field public static final enum EPUB_CORRUPT:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

.field public static final enum EPUB_UNKNOWN:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 45
    new-instance v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    const-string v1, "EPUB_3"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_3:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    new-instance v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    const-string v1, "EPUB_2"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_2:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    new-instance v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    const-string v1, "EPUB_UNKNOWN"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_UNKNOWN:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    new-instance v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    const-string v1, "EPUB_CORRUPT"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_CORRUPT:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    .line 44
    sget-object v6, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_3:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_2:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_UNKNOWN:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->$VALUES:[Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;
    .locals 1

    .line 44
    const-class v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;
    .locals 1

    .line 44
    sget-object v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->$VALUES:[Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    return-object v0
.end method
