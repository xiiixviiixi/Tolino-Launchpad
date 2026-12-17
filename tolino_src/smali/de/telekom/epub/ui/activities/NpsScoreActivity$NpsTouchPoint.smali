.class public final Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;
.super Ljava/lang/Object;
.source "NpsScoreActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NpsScoreActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NpsTouchPoint"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0010\u0018\u00002\u00020\u0001B7\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\u0010\u0008\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\nR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\"\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0014\"\u0004\u0008\u0018\u0010\u0016\u00a8\u0006\u0019"
    }
    d2 = {
        "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;",
        "",
        "touchPointName",
        "",
        "active",
        "",
        "summary",
        "questions",
        "",
        "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;",
        "(Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;)V",
        "getActive",
        "()Z",
        "setActive",
        "(Z)V",
        "getQuestions",
        "()Ljava/util/List;",
        "setQuestions",
        "(Ljava/util/List;)V",
        "getSummary",
        "()Ljava/lang/String;",
        "setSummary",
        "(Ljava/lang/String;)V",
        "getTouchPointName",
        "setTouchPointName",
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
.field private active:Z

.field private questions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;",
            ">;"
        }
    .end annotation
.end field

.field private summary:Ljava/lang/String;

.field private touchPointName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xf

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;-><init>(Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "touchPointName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 298
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->touchPointName:Ljava/lang/String;

    .line 299
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->active:Z

    .line 300
    iput-object p3, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->summary:Ljava/lang/String;

    .line 301
    iput-object p4, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->questions:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    const-string p1, ""

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    const/4 p2, 0x0

    :cond_1
    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_2

    move-object p3, v0

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    move-object p4, v0

    .line 297
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;-><init>(Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public final getActive()Z
    .locals 1

    .line 299
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->active:Z

    return v0
.end method

.method public final getQuestions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;",
            ">;"
        }
    .end annotation

    .line 301
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->questions:Ljava/util/List;

    return-object v0
.end method

.method public final getSummary()Ljava/lang/String;
    .locals 1

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->summary:Ljava/lang/String;

    return-object v0
.end method

.method public final getTouchPointName()Ljava/lang/String;
    .locals 1

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->touchPointName:Ljava/lang/String;

    return-object v0
.end method

.method public final setActive(Z)V
    .locals 0

    .line 299
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->active:Z

    return-void
.end method

.method public final setQuestions(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;",
            ">;)V"
        }
    .end annotation

    .line 301
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->questions:Ljava/util/List;

    return-void
.end method

.method public final setSummary(Ljava/lang/String;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->summary:Ljava/lang/String;

    return-void
.end method

.method public final setTouchPointName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 298
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->touchPointName:Ljava/lang/String;

    return-void
.end method
