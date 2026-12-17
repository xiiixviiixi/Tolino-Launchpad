.class public final enum Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;
.super Ljava/lang/Enum;
.source "SleepScreenType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

.field public static final enum SUSPEND:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

.field public static final enum SUSPEND_BATTERYFULL:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

.field public static final enum SUSPEND_CHARGING:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 4
    new-instance v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    const-string v1, "SUSPEND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    .line 5
    new-instance v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    const-string v1, "SUSPEND_CHARGING"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_CHARGING:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    .line 6
    new-instance v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    const-string v1, "SUSPEND_BATTERYFULL"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_BATTERYFULL:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    .line 3
    sget-object v5, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_CHARGING:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->$VALUES:[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;
    .locals 1

    .line 3
    const-class v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;
    .locals 1

    .line 3
    sget-object v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->$VALUES:[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    return-object v0
.end method
