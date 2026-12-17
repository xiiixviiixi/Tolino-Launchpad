.class public final enum Lde/telekom/epub/business/types/TraceContentSeverityType;
.super Ljava/lang/Enum;
.source "TraceContentSeverityType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/types/TraceContentSeverityType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/types/TraceContentSeverityType;

.field public static final enum DEBUG:Lde/telekom/epub/business/types/TraceContentSeverityType;

.field public static final enum ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

.field public static final enum INFO:Lde/telekom/epub/business/types/TraceContentSeverityType;

.field public static final enum WARNING:Lde/telekom/epub/business/types/TraceContentSeverityType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 13
    new-instance v0, Lde/telekom/epub/business/types/TraceContentSeverityType;

    const-string v1, "ERROR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/types/TraceContentSeverityType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    .line 18
    new-instance v0, Lde/telekom/epub/business/types/TraceContentSeverityType;

    const-string v1, "WARNING"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/business/types/TraceContentSeverityType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/TraceContentSeverityType;->WARNING:Lde/telekom/epub/business/types/TraceContentSeverityType;

    .line 23
    new-instance v0, Lde/telekom/epub/business/types/TraceContentSeverityType;

    const-string v1, "INFO"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/business/types/TraceContentSeverityType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/TraceContentSeverityType;->INFO:Lde/telekom/epub/business/types/TraceContentSeverityType;

    .line 28
    new-instance v0, Lde/telekom/epub/business/types/TraceContentSeverityType;

    const-string v1, "DEBUG"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/business/types/TraceContentSeverityType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/TraceContentSeverityType;->DEBUG:Lde/telekom/epub/business/types/TraceContentSeverityType;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/business/types/TraceContentSeverityType;

    .line 8
    sget-object v6, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/business/types/TraceContentSeverityType;->WARNING:Lde/telekom/epub/business/types/TraceContentSeverityType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/types/TraceContentSeverityType;->INFO:Lde/telekom/epub/business/types/TraceContentSeverityType;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/business/types/TraceContentSeverityType;->$VALUES:[Lde/telekom/epub/business/types/TraceContentSeverityType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/types/TraceContentSeverityType;
    .locals 1

    .line 8
    const-class v0, Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/types/TraceContentSeverityType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/types/TraceContentSeverityType;
    .locals 1

    .line 8
    sget-object v0, Lde/telekom/epub/business/types/TraceContentSeverityType;->$VALUES:[Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/types/TraceContentSeverityType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/types/TraceContentSeverityType;

    return-object v0
.end method
