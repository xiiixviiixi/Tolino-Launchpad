.class public final enum Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ColumnGapOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

.field public static final enum DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 248
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    const/16 v3, 0x14

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    const/4 v1, 0x1

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    aput-object v0, v1, v2

    .line 247
    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 252
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 253
    iput p3, p0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;
    .locals 1

    .line 247
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;
    .locals 1

    .line 247
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    return-object v0
.end method
