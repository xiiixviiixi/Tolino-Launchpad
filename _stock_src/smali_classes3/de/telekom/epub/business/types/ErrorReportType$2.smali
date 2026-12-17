.class final enum Lde/telekom/epub/business/types/ErrorReportType$2;
.super Lde/telekom/epub/business/types/ErrorReportType;
.source "ErrorReportType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/types/ErrorReportType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/business/types/ErrorReportType;-><init>(Ljava/lang/String;ILde/telekom/epub/business/types/ErrorReportType$1;)V

    return-void
.end method


# virtual methods
.method public toChar()Ljava/lang/String;
    .locals 1

    const-string v0, "A"

    return-object v0
.end method

.method public toInt()I
    .locals 1

    const/16 v0, 0x3f3

    return v0
.end method
