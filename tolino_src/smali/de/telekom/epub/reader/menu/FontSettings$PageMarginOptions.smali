.class public final enum Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PageMarginOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

.field public static final enum BIG:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

.field public static final enum DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

.field public static final enum NONE:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 258
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    const/16 v3, 0x32

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    .line 259
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    const-string v1, "BIG"

    const/4 v3, 0x1

    const/16 v4, 0x64

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    .line 260
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    const-string v1, "NONE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v2}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->NONE:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    .line 257
    sget-object v5, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 264
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 265
    iput p3, p0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->value:I

    return-void
.end method

.method public static getOptionFromInt(I)Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;
    .locals 2

    .line 269
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    iget v1, v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->value:I

    if-gt v1, p0, :cond_0

    return-object v0

    .line 271
    :cond_0
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->NONE:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    iget v1, v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->value:I

    if-ne v1, p0, :cond_1

    return-object v0

    .line 274
    :cond_1
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;
    .locals 1

    .line 257
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;
    .locals 1

    .line 257
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    return-object v0
.end method
