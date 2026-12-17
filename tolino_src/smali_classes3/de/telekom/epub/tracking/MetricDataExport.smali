.class public final Lde/telekom/epub/tracking/MetricDataExport;
.super Ljava/lang/Object;
.source "MetricData.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0018\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B9\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0002\u0010\nJ\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\tH\u00c6\u0003J=\u0010 \u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\tH\u00c6\u0001J\u0013\u0010!\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010$\u001a\u00020%H\u00d6\u0001J\t\u0010&\u001a\u00020\u0003H\u00d6\u0001R\u001a\u0010\u0007\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001c\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u000c\"\u0004\u0008\u0014\u0010\u000eR\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u000c\"\u0004\u0008\u001a\u0010\u000e\u00a8\u0006\'"
    }
    d2 = {
        "Lde/telekom/epub/tracking/MetricDataExport;",
        "",
        "softwareVersion",
        "",
        "osVersion",
        "recordedAt",
        "",
        "ContentType",
        "metrics",
        "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;",
        "(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)V",
        "getContentType",
        "()Ljava/lang/String;",
        "setContentType",
        "(Ljava/lang/String;)V",
        "getMetrics",
        "()Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;",
        "setMetrics",
        "(Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)V",
        "getOsVersion",
        "setOsVersion",
        "getRecordedAt",
        "()J",
        "setRecordedAt",
        "(J)V",
        "getSoftwareVersion",
        "setSoftwareVersion",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private ContentType:Ljava/lang/String;

.field private metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

.field private osVersion:Ljava/lang/String;

.field private recordedAt:J

.field private softwareVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lde/telekom/epub/tracking/MetricDataExport;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)V
    .locals 1

    const-string v0, "softwareVersion"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "osVersion"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ContentType"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    .line 24
    iput-wide p3, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    .line 25
    iput-object p5, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    .line 26
    iput-object p6, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 4

    and-int/lit8 p8, p7, 0x1

    const-string v0, ""

    if-eqz p8, :cond_0

    move-object p8, v0

    goto :goto_0

    :cond_0
    move-object p8, p1

    :goto_0
    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    move-object v1, v0

    goto :goto_1

    :cond_1
    move-object v1, p2

    :goto_1
    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    const-wide/16 p3, 0x0

    :cond_2
    move-wide v2, p3

    and-int/lit8 p1, p7, 0x8

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, p5

    :goto_2
    and-int/lit8 p1, p7, 0x10

    if-eqz p1, :cond_4

    const/4 p6, 0x0

    :cond_4
    move-object p7, p6

    move-object p1, p0

    move-object p2, p8

    move-object p3, v1

    move-wide p4, v2

    move-object p6, v0

    .line 21
    invoke-direct/range {p1 .. p7}, Lde/telekom/epub/tracking/MetricDataExport;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)V

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/tracking/MetricDataExport;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;ILjava/lang/Object;)Lde/telekom/epub/tracking/MetricDataExport;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p5, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    :cond_3
    move-object v2, p5

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p6, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    :cond_4
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-wide p5, v0

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lde/telekom/epub/tracking/MetricDataExport;->copy(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)Lde/telekom/epub/tracking/MetricDataExport;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)Lde/telekom/epub/tracking/MetricDataExport;
    .locals 8

    const-string v0, "softwareVersion"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "osVersion"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ContentType"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lde/telekom/epub/tracking/MetricDataExport;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/tracking/MetricDataExport;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/tracking/MetricDataExport;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/tracking/MetricDataExport;

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    iget-object v3, p1, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    iget-object v3, p1, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    iget-wide v5, p1, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    iget-object v3, p1, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    iget-object p1, p1, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getContentType()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    return-object v0
.end method

.method public final getMetrics()Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;
    .locals 1

    .line 26
    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    return-object v0
.end method

.method public final getOsVersion()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    return-object v0
.end method

.method public final getRecordedAt()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    return-wide v0
.end method

.method public final getSoftwareVersion()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    invoke-static {v1, v2}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public final setContentType(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    return-void
.end method

.method public final setMetrics(Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    return-void
.end method

.method public final setOsVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    return-void
.end method

.method public final setRecordedAt(J)V
    .locals 0

    .line 24
    iput-wide p1, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    return-void
.end method

.method public final setSoftwareVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MetricDataExport(softwareVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->softwareVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", osVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->osVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", recordedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->recordedAt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", ContentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->ContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", metrics="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataExport;->metrics:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
