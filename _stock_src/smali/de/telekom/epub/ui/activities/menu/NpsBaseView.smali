.class public Lde/telekom/epub/ui/activities/menu/NpsBaseView;
.super Landroid/widget/LinearLayout;
.source "NpsBaseView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/NpsBaseView$Companion;,
        Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u000b\u0008\u0016\u0018\u0000 +2\u00020\u0001:\u0002+,B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u0016\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u000c2\u0006\u0010$\u001a\u00020\u000cJ\u0010\u0010%\u001a\u00020\"2\u0006\u0010&\u001a\u00020\u000fH\u0016J\u0010\u0010\'\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010\u0016J\u0010\u0010)\u001a\u00020\"2\u0008\u0010*\u001a\u0004\u0018\u00010\u0016R\u0014\u0010\u0007\u001a\u00020\u0008X\u0080D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u000b\u001a\u00020\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\rR\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u0008@@X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\n\"\u0004\u0008\u0013\u0010\u0014R\u001a\u0010\u0015\u001a\u00020\u0016X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR$\u0010\u001b\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u0008@@X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\n\"\u0004\u0008\u001d\u0010\u0014R\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010\u0018\"\u0004\u0008 \u0010\u001a\u00a8\u0006-"
    }
    d2 = {
        "Lde/telekom/epub/ui/activities/menu/NpsBaseView;",
        "Landroid/widget/LinearLayout;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "NO_CHOICE",
        "",
        "getNO_CHOICE$ePub_V200_eInk_api19Release",
        "()I",
        "isRatingValid",
        "",
        "()Z",
        "mChoiceListener",
        "Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;",
        "<set-?>",
        "npsRatingVal",
        "getNpsRatingVal",
        "setNpsRatingVal$ePub_V200_eInk_api19Release",
        "(I)V",
        "npsType",
        "",
        "getNpsType",
        "()Ljava/lang/String;",
        "setNpsType",
        "(Ljava/lang/String;)V",
        "prevRatingVal",
        "getPrevRatingVal",
        "setPrevRatingVal$ePub_V200_eInk_api19Release",
        "questionKey",
        "getQuestionKey",
        "setQuestionKey",
        "onChoiceMade",
        "",
        "hasChanged",
        "isValid",
        "setChoiceListener",
        "choiceListener",
        "setQuestionContent",
        "content",
        "setQuestionTitle",
        "title",
        "Companion",
        "OnChoiceListener",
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


# static fields
.field public static final Companion:Lde/telekom/epub/ui/activities/menu/NpsBaseView$Companion;

.field public static final npsTypeTolinos:Ljava/lang/String; = "6tolino"

.field public static final npsTypeYesNo:Ljava/lang/String; = "yesno"


# instance fields
.field private final NO_CHOICE:I

.field private mChoiceListener:Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;

.field private npsRatingVal:I

.field public npsType:Ljava/lang/String;

.field private prevRatingVal:I

.field private questionKey:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lde/telekom/epub/ui/activities/menu/NpsBaseView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/activities/menu/NpsBaseView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->Companion:Lde/telekom/epub/ui/activities/menu/NpsBaseView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 8
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 15
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->NO_CHOICE:I

    .line 19
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->npsRatingVal:I

    .line 22
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->prevRatingVal:I

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 0

    return-void
.end method

.method public final getNO_CHOICE$ePub_V200_eInk_api19Release()I
    .locals 1

    .line 15
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->NO_CHOICE:I

    return v0
.end method

.method public final getNpsRatingVal()I
    .locals 1

    .line 19
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->npsRatingVal:I

    return v0
.end method

.method public final getNpsType()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->npsType:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "npsType"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getPrevRatingVal()I
    .locals 1

    .line 22
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->prevRatingVal:I

    return v0
.end method

.method public final getQuestionKey()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->questionKey:Ljava/lang/String;

    return-object v0
.end method

.method public final isRatingValid()Z
    .locals 2

    .line 26
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->npsRatingVal:I

    iget v1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->NO_CHOICE:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final onChoiceMade(ZZ)V
    .locals 1

    .line 35
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->mChoiceListener:Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0, p1, p2}, Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;->onChoice(ZZ)V

    :goto_0
    return-void
.end method

.method public setChoiceListener(Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;)V
    .locals 1

    const-string v0, "choiceListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->mChoiceListener:Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;

    return-void
.end method

.method public final setNpsRatingVal$ePub_V200_eInk_api19Release(I)V
    .locals 0

    .line 20
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->npsRatingVal:I

    return-void
.end method

.method public final setNpsType(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->npsType:Ljava/lang/String;

    return-void
.end method

.method public final setPrevRatingVal$ePub_V200_eInk_api19Release(I)V
    .locals 0

    .line 23
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->prevRatingVal:I

    return-void
.end method

.method public final setQuestionContent(Ljava/lang/String;)V
    .locals 1

    .line 47
    sget v0, Lde/telekom/epub/R$id;->tvQuestionContent:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setQuestionKey(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->questionKey:Ljava/lang/String;

    return-void
.end method

.method public final setQuestionTitle(Ljava/lang/String;)V
    .locals 1

    .line 43
    sget v0, Lde/telekom/epub/R$id;->tvQuestionTitle:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
