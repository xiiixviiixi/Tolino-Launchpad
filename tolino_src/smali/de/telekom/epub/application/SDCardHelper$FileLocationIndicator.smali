.class public final enum Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;
.super Ljava/lang/Enum;
.source "SDCardHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/application/SDCardHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FileLocationIndicator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

.field public static final enum CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

.field public static final enum EXTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

.field public static final enum EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

.field public static final enum INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

.field public static final enum INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 46
    new-instance v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    const-string v1, "INTERNAL_ONLY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    new-instance v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    const-string v1, "EXTERNAL_ONLY"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    new-instance v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    const-string v1, "CLOUD_ONLY"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    new-instance v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    const-string v1, "INTERNAL_CLOUD"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    new-instance v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    const-string v1, "EXTERNAL_CLOUD"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    const/4 v1, 0x5

    new-array v1, v1, [Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    .line 45
    sget-object v7, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    aput-object v7, v1, v2

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    aput-object v2, v1, v5

    aput-object v0, v1, v6

    sput-object v1, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->$VALUES:[Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;
    .locals 1

    .line 45
    const-class v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;
    .locals 1

    .line 45
    sget-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->$VALUES:[Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    invoke-virtual {v0}, [Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-object v0
.end method
