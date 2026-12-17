.class public final enum Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TextAlignOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

.field public static final enum CENTER:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

.field public static final enum DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

.field public static final enum JUSTIFY:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

.field public static final enum LEFT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;


# instance fields
.field public final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 179
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    const-string/jumbo v3, "unset"

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    .line 180
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    const-string v1, "JUSTIFY"

    const/4 v3, 0x1

    const-string v4, "justify"

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->JUSTIFY:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    .line 181
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    const-string v1, "LEFT"

    const/4 v4, 0x2

    const-string v5, "left"

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->LEFT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    .line 182
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    const-string v1, "CENTER"

    const/4 v5, 0x3

    const-string v6, "center"

    invoke-direct {v0, v1, v5, v6}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->CENTER:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    .line 178
    sget-object v6, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->JUSTIFY:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->LEFT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 186
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 187
    iput-object p3, p0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    return-void
.end method

.method public static getOptionFromString(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;
    .locals 1

    .line 191
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->JUSTIFY:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->JUSTIFY:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    return-object p0

    .line 193
    :cond_0
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->CENTER:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 194
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->CENTER:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    return-object p0

    .line 195
    :cond_1
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->LEFT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 196
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->LEFT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    return-object p0

    .line 198
    :cond_2
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;
    .locals 1

    .line 178
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;
    .locals 1

    .line 178
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    return-object v0
.end method
