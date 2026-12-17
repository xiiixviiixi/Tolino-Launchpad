.class public abstract enum Lde/telekom/epub/business/types/DocumentType;
.super Ljava/lang/Enum;
.source "DocumentType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/types/DocumentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/types/DocumentType;

.field public static final enum acsm:Lde/telekom/epub/business/types/DocumentType;

.field public static final enum epub:Lde/telekom/epub/business/types/DocumentType;

.field public static final enum lcpl:Lde/telekom/epub/business/types/DocumentType;

.field public static final enum pdf:Lde/telekom/epub/business/types/DocumentType;

.field public static final enum txt:Lde/telekom/epub/business/types/DocumentType;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 20
    new-instance v0, Lde/telekom/epub/business/types/DocumentType$1;

    const-string v1, "pdf"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/types/DocumentType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    .line 43
    new-instance v0, Lde/telekom/epub/business/types/DocumentType$2;

    const-string v1, "epub"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/business/types/DocumentType$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    .line 66
    new-instance v0, Lde/telekom/epub/business/types/DocumentType$3;

    const-string v1, "acsm"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/business/types/DocumentType$3;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    .line 89
    new-instance v0, Lde/telekom/epub/business/types/DocumentType$4;

    const-string/jumbo v1, "txt"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/business/types/DocumentType$4;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    .line 112
    new-instance v0, Lde/telekom/epub/business/types/DocumentType$5;

    const-string v1, "lcpl"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/business/types/DocumentType$5;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    const/4 v1, 0x5

    new-array v1, v1, [Lde/telekom/epub/business/types/DocumentType;

    .line 15
    sget-object v7, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    aput-object v7, v1, v2

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    aput-object v2, v1, v5

    aput-object v0, v1, v6

    sput-object v1, Lde/telekom/epub/business/types/DocumentType;->$VALUES:[Lde/telekom/epub/business/types/DocumentType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILde/telekom/epub/business/types/DocumentType$1;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/types/DocumentType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Lde/telekom/epub/business/types/DocumentType;
    .locals 1

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 150
    :cond_0
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 148
    :cond_1
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 146
    :cond_2
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 144
    :cond_3
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 142
    :cond_4
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    return-object p0
.end method

.method public static fromMimeType(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 169
    :cond_0
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 170
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 172
    :cond_1
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 173
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 175
    :cond_2
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 176
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 178
    :cond_3
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 179
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 181
    :cond_4
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 182
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    :cond_5
    return-object v0
.end method

.method public static fromName(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 199
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v2}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 200
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 202
    :cond_1
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v2}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 203
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 205
    :cond_2
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v2}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 206
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 208
    :cond_3
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v2}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 209
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    .line 211
    :cond_4
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 212
    sget-object p0, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    return-object p0

    :cond_5
    return-object v0
.end method

.method public static isSupported(I)Z
    .locals 0

    .line 227
    invoke-static {p0}, Lde/telekom/epub/business/types/DocumentType;->fromInt(I)Lde/telekom/epub/business/types/DocumentType;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSupported(Ljava/lang/String;)Z
    .locals 0

    .line 239
    invoke-static {p0}, Lde/telekom/epub/business/types/DocumentType;->fromName(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSupportedMimeType(Ljava/lang/String;)Z
    .locals 0

    .line 251
    invoke-static {p0}, Lde/telekom/epub/business/types/DocumentType;->fromMimeType(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static supportedTypes()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 262
    invoke-static {}, Lde/telekom/epub/business/types/DocumentType;->values()[Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 263
    invoke-virtual {v4}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static supportedTypesInt()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 275
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 276
    invoke-static {}, Lde/telekom/epub/business/types/DocumentType;->values()[Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 277
    invoke-virtual {v4}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;
    .locals 1

    .line 15
    const-class v0, Lde/telekom/epub/business/types/DocumentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/types/DocumentType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/types/DocumentType;
    .locals 1

    .line 15
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->$VALUES:[Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/types/DocumentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/types/DocumentType;

    return-object v0
.end method


# virtual methods
.method public abstract getFileExt()Ljava/lang/String;
.end method

.method public abstract getMimeType()Ljava/lang/String;
.end method

.method public abstract toInt()I
.end method
