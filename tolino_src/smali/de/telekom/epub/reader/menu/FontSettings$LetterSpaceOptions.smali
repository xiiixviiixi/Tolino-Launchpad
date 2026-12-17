.class public final enum Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LetterSpaceOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

.field public static final enum BIG:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

.field public static final enum DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

.field public static final enum SLIGHTLY_BIGGER:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 226
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    const-string v1, "BIG"

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    .line 227
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    const-string v1, "SLIGHTLY_BIGGER"

    const/4 v3, 0x1

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->SLIGHTLY_BIGGER:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    .line 228
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    const-string v1, "DEFAULT"

    invoke-direct {v0, v1, v4, v2}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    .line 225
    sget-object v5, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->SLIGHTLY_BIGGER:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 232
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 233
    iput p3, p0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->value:I

    return-void
.end method

.method public static getOptionFromInt(I)Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;
    .locals 2

    .line 237
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    iget v1, v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->value:I

    if-gt v1, p0, :cond_0

    return-object v0

    .line 239
    :cond_0
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->SLIGHTLY_BIGGER:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    iget v1, v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->value:I

    if-ne v1, p0, :cond_1

    return-object v0

    .line 242
    :cond_1
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;
    .locals 1

    .line 225
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;
    .locals 1

    .line 225
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    return-object v0
.end method
