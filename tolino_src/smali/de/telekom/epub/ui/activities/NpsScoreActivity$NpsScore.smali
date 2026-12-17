.class public final Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;
.super Ljava/lang/Object;
.source "NpsScoreActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NpsScoreActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NpsScore"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0010\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0008R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0007\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\n\"\u0004\u0008\u0012\u0010\u000cR\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\n\"\u0004\u0008\u0014\u0010\u000c\u00a8\u0006\u0015"
    }
    d2 = {
        "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;",
        "",
        "num_question",
        "",
        "rating",
        "",
        "version",
        "survey_id",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
        "getNum_question",
        "()Ljava/lang/String;",
        "setNum_question",
        "(Ljava/lang/String;)V",
        "getRating",
        "()I",
        "setRating",
        "(I)V",
        "getSurvey_id",
        "setSurvey_id",
        "getVersion",
        "setVersion",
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
.field private num_question:Ljava/lang/String;

.field private rating:I

.field private survey_id:Ljava/lang/String;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "num_question"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "version"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "survey_id"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->num_question:Ljava/lang/String;

    iput p2, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->rating:I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->version:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->survey_id:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getNum_question()Ljava/lang/String;
    .locals 1

    .line 289
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->num_question:Ljava/lang/String;

    return-object v0
.end method

.method public final getRating()I
    .locals 1

    .line 289
    iget v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->rating:I

    return v0
.end method

.method public final getSurvey_id()Ljava/lang/String;
    .locals 1

    .line 289
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->survey_id:Ljava/lang/String;

    return-object v0
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 1

    .line 289
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->version:Ljava/lang/String;

    return-object v0
.end method

.method public final setNum_question(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 289
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->num_question:Ljava/lang/String;

    return-void
.end method

.method public final setRating(I)V
    .locals 0

    .line 289
    iput p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->rating:I

    return-void
.end method

.method public final setSurvey_id(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 289
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->survey_id:Ljava/lang/String;

    return-void
.end method

.method public final setVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 289
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;->version:Ljava/lang/String;

    return-void
.end method
