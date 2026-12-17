.class public final enum Lde/telekom/epub/application/Globals$ReaderEngines;
.super Ljava/lang/Enum;
.source "Globals.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/application/Globals;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ReaderEngines"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/application/Globals$ReaderEngines;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/application/Globals$ReaderEngines;

.field public static final enum AUTO:Lde/telekom/epub/application/Globals$ReaderEngines;

.field public static final enum LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

.field public static final enum LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

.field public static final enum NOT_DEFINDED:Lde/telekom/epub/application/Globals$ReaderEngines;

.field public static final enum READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

.field public static final enum RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 206
    new-instance v0, Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string v1, "NOT_DEFINDED"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/application/Globals$ReaderEngines;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->NOT_DEFINDED:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 207
    new-instance v0, Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string v1, "AUTO"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v2}, Lde/telekom/epub/application/Globals$ReaderEngines;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->AUTO:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 208
    new-instance v0, Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string v1, "READIUM"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v3}, Lde/telekom/epub/application/Globals$ReaderEngines;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 209
    new-instance v0, Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string v1, "RMSDK"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v4}, Lde/telekom/epub/application/Globals$ReaderEngines;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 210
    new-instance v0, Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string v1, "LITES_TENG"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6, v5}, Lde/telekom/epub/application/Globals$ReaderEngines;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 211
    new-instance v0, Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string v1, "LITES_READIUM"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7, v6}, Lde/telekom/epub/application/Globals$ReaderEngines;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    const/4 v1, 0x6

    new-array v1, v1, [Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 205
    sget-object v8, Lde/telekom/epub/application/Globals$ReaderEngines;->NOT_DEFINDED:Lde/telekom/epub/application/Globals$ReaderEngines;

    aput-object v8, v1, v2

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->AUTO:Lde/telekom/epub/application/Globals$ReaderEngines;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    aput-object v2, v1, v6

    aput-object v0, v1, v7

    sput-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->$VALUES:[Lde/telekom/epub/application/Globals$ReaderEngines;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 215
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 216
    iput p3, p0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    return-void
.end method

.method public static fromEngineId(I)Lde/telekom/epub/application/Globals$ReaderEngines;
    .locals 5

    .line 220
    invoke-static {}, Lde/telekom/epub/application/Globals$ReaderEngines;->values()[Lde/telekom/epub/application/Globals$ReaderEngines;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 221
    iget v4, v3, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 225
    :cond_1
    sget-object p0, Lde/telekom/epub/application/Globals$ReaderEngines;->NOT_DEFINDED:Lde/telekom/epub/application/Globals$ReaderEngines;

    return-object p0
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 0

    .line 229
    invoke-static {p0}, Lde/telekom/epub/application/Globals$ReaderEngines;->fromEngineId(I)Lde/telekom/epub/application/Globals$ReaderEngines;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/Globals$ReaderEngines;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/application/Globals$ReaderEngines;
    .locals 1

    .line 205
    const-class v0, Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/application/Globals$ReaderEngines;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/application/Globals$ReaderEngines;
    .locals 1

    .line 205
    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->$VALUES:[Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-virtual {v0}, [Lde/telekom/epub/application/Globals$ReaderEngines;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/application/Globals$ReaderEngines;

    return-object v0
.end method
