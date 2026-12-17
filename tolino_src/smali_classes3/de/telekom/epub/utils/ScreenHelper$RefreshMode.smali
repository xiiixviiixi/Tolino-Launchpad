.class public final enum Lde/telekom/epub/utils/ScreenHelper$RefreshMode;
.super Ljava/lang/Enum;
.source "ScreenHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/ScreenHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RefreshMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/utils/ScreenHelper$RefreshMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum FULL_REFRESH:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum FULL_REFRESH_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum FULL_REFRESH_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum GC4_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum GLR16_FULL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

.field public static final enum GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;


# instance fields
.field public final intValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 62
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->access$000()I

    move-result v1

    const-string v2, "DEFAULT_UI_MODE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 64
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/16 v1, 0x22

    :goto_0
    const-string v4, "FULL_REFRESH"

    const/4 v5, 0x1

    invoke-direct {v0, v4, v5, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 66
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x64

    goto :goto_1

    :cond_1
    const/16 v1, 0x62

    :goto_1
    const-string v4, "FULL_REFRESH_WAIT"

    const/4 v6, 0x2

    invoke-direct {v0, v4, v6, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 68
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x4

    goto :goto_2

    :cond_2
    const/4 v1, 0x2

    :goto_2
    const-string v4, "FULL_REFRESH_PARTIAL"

    const/4 v7, 0x3

    invoke-direct {v0, v4, v7, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 70
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x44

    goto :goto_3

    :cond_3
    const/16 v1, 0x42

    :goto_3
    const-string v4, "FULL_REFRESH_PARTIAL_WAIT"

    invoke-direct {v0, v4, v2, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 72
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, 0x400048

    goto :goto_4

    :cond_4
    const/16 v1, 0x843

    :goto_4
    const-string v4, "GC4_WAIT_MONOCHROME"

    const/4 v8, 0x5

    invoke-direct {v0, v4, v8, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GC4_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 74
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_5

    const v1, 0x400050

    goto :goto_5

    :cond_5
    const/16 v1, 0x845

    :goto_5
    const-string v4, "A2_MODE_WAIT_MONOCHROME"

    const/4 v9, 0x6

    invoke-direct {v0, v4, v9, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 76
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    const/4 v4, 0x7

    if-eqz v1, :cond_6

    const/16 v1, 0x40

    goto :goto_6

    :cond_6
    const/4 v1, 0x7

    :goto_6
    const-string v10, "GLR16_PARTIAL"

    invoke-direct {v0, v10, v4, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 78
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_7

    const/16 v1, 0x60

    goto :goto_7

    :cond_7
    const/16 v1, 0x27

    :goto_7
    const-string v10, "GLR16_FULL"

    const/16 v11, 0x8

    invoke-direct {v0, v10, v11, v1}, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_FULL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    const/16 v1, 0x9

    new-array v1, v1, [Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    .line 60
    sget-object v10, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v10, v1, v3

    sget-object v3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v3, v1, v5

    sget-object v3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v3, v1, v6

    sget-object v3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v3, v1, v7

    sget-object v3, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v3, v1, v2

    sget-object v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GC4_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v2, v1, v8

    sget-object v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v2, v1, v9

    sget-object v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    aput-object v2, v1, v4

    aput-object v0, v1, v11

    sput-object v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->$VALUES:[Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 82
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 83
    iput p3, p0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/utils/ScreenHelper$RefreshMode;
    .locals 1

    .line 60
    const-class v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/utils/ScreenHelper$RefreshMode;
    .locals 1

    .line 60
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->$VALUES:[Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    invoke-virtual {v0}, [Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    return-object v0
.end method
