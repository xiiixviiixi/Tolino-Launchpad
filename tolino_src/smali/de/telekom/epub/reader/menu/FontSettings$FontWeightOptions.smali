.class public final enum Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FontWeightOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

.field public static final enum DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

.field public static final FONT_WEIGHT_CHANGE_OFFSET:I

.field public static final MAXIMUM_FONT_WEIGHT:I = 0x384

.field public static final MINIMUM_FONT_WEIGHT:I


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 129
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    const/16 v3, 0x190

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    const/4 v1, 0x1

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    aput-object v0, v1, v2

    .line 128
    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    .line 131
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x64

    goto :goto_0

    :cond_0
    const/16 v0, 0x384

    :goto_0
    sput v0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->FONT_WEIGHT_CHANGE_OFFSET:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 136
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 137
    iput p3, p0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;
    .locals 1

    .line 128
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;
    .locals 1

    .line 128
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    return-object v0
.end method
