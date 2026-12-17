.class public abstract enum Lde/telekom/epub/business/types/ErrorReportType;
.super Ljava/lang/Enum;
.source "ErrorReportType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/types/ErrorReportType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/types/ErrorReportType;

.field public static final enum anr:Lde/telekom/epub/business/types/ErrorReportType;

.field public static final enum crash:Lde/telekom/epub/business/types/ErrorReportType;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 15
    new-instance v0, Lde/telekom/epub/business/types/ErrorReportType$1;

    const-string v1, "crash"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/types/ErrorReportType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/ErrorReportType;->crash:Lde/telekom/epub/business/types/ErrorReportType;

    .line 32
    new-instance v0, Lde/telekom/epub/business/types/ErrorReportType$2;

    const-string v1, "anr"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/business/types/ErrorReportType$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/ErrorReportType;->anr:Lde/telekom/epub/business/types/ErrorReportType;

    const/4 v1, 0x2

    new-array v1, v1, [Lde/telekom/epub/business/types/ErrorReportType;

    .line 10
    sget-object v4, Lde/telekom/epub/business/types/ErrorReportType;->crash:Lde/telekom/epub/business/types/ErrorReportType;

    aput-object v4, v1, v2

    aput-object v0, v1, v3

    sput-object v1, Lde/telekom/epub/business/types/ErrorReportType;->$VALUES:[Lde/telekom/epub/business/types/ErrorReportType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILde/telekom/epub/business/types/ErrorReportType$1;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/types/ErrorReportType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromChar(Ljava/lang/String;)Lde/telekom/epub/business/types/ErrorReportType;
    .locals 1

    .line 53
    sget-object v0, Lde/telekom/epub/business/types/ErrorReportType;->anr:Lde/telekom/epub/business/types/ErrorReportType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/ErrorReportType;->toChar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 54
    sget-object p0, Lde/telekom/epub/business/types/ErrorReportType;->anr:Lde/telekom/epub/business/types/ErrorReportType;

    return-object p0

    .line 56
    :cond_0
    sget-object p0, Lde/telekom/epub/business/types/ErrorReportType;->crash:Lde/telekom/epub/business/types/ErrorReportType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/types/ErrorReportType;
    .locals 1

    .line 10
    const-class v0, Lde/telekom/epub/business/types/ErrorReportType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/types/ErrorReportType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/types/ErrorReportType;
    .locals 1

    .line 10
    sget-object v0, Lde/telekom/epub/business/types/ErrorReportType;->$VALUES:[Lde/telekom/epub/business/types/ErrorReportType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/types/ErrorReportType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/types/ErrorReportType;

    return-object v0
.end method


# virtual methods
.method public abstract toChar()Ljava/lang/String;
.end method

.method public abstract toInt()I
.end method
