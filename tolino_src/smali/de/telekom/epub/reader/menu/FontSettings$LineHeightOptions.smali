.class public final enum Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LineHeightOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

.field public static final enum DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

.field public static final enum NARROW:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

.field public static final enum WIDE:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;


# instance fields
.field public final value:F


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 142
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    const-string v1, "WIDE"

    const/4 v2, 0x0

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    .line 143
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    const-string v1, "NARROW"

    const/4 v3, 0x1

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    .line 144
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    const-string v1, "DEFAULT"

    const/4 v4, 0x2

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    .line 141
    sget-object v5, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)V"
        }
    .end annotation

    .line 148
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 149
    iput p3, p0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->value:F

    return-void
.end method

.method public static getOptionFromFloat(F)Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;
    .locals 1

    .line 153
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->access$000()F

    move-result v0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    .line 154
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    return-object p0

    .line 155
    :cond_0
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->access$000()F

    move-result v0

    cmpg-float p0, p0, v0

    if-gez p0, :cond_1

    .line 156
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    return-object p0

    .line 158
    :cond_1
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;
    .locals 1

    .line 141
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;
    .locals 1

    .line 141
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    return-object v0
.end method
