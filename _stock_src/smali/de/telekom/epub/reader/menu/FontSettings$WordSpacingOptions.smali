.class public final enum Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WordSpacingOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

.field public static final enum DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

.field public static final enum NARROW:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

.field public static final enum WIDE:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 204
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    const-string v1, "NARROW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    .line 205
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    const-string v1, "DEFAULT"

    const/4 v3, 0x1

    const/4 v4, 0x5

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    .line 206
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    const-string v1, "WIDE"

    const/4 v4, 0x2

    const/16 v5, 0xa

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    .line 203
    sget-object v5, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 210
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 211
    iput p3, p0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->value:I

    return-void
.end method

.method public static getOptionFromInt(I)Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;
    .locals 2

    .line 215
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    iget v1, v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->value:I

    if-ne v1, p0, :cond_0

    return-object v0

    .line 217
    :cond_0
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    iget v1, v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->value:I

    if-ne v1, p0, :cond_1

    return-object v0

    .line 220
    :cond_1
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;
    .locals 1

    .line 203
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;
    .locals 1

    .line 203
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    return-object v0
.end method
