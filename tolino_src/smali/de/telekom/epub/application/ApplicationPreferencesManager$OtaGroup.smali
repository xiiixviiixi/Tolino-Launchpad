.class public final enum Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;
.super Ljava/lang/Enum;
.source "ApplicationPreferencesManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/application/ApplicationPreferencesManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OtaGroup"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

.field public static final enum ALPHA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

.field public static final enum BETA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

.field public static final enum GAMMA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

.field public static final enum NONE:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1540
    new-instance v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->NONE:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    new-instance v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    const-string v1, "ALPHA"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->ALPHA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    new-instance v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    const-string v1, "BETA"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->BETA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    new-instance v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    const-string v1, "GAMMA"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->GAMMA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    sget-object v6, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->NONE:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->ALPHA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->BETA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->$VALUES:[Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1540
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;
    .locals 1

    .line 1540
    const-class v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;
    .locals 1

    .line 1540
    sget-object v0, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->$VALUES:[Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    invoke-virtual {v0}, [Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    return-object v0
.end method
