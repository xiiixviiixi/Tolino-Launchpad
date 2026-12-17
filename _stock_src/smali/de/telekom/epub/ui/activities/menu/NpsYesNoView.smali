.class public final Lde/telekom/epub/ui/activities/menu/NpsYesNoView;
.super Lde/telekom/epub/ui/activities/menu/NpsBaseView;
.source "NpsYesNoView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lde/telekom/epub/ui/activities/menu/NpsYesNoView;",
        "Lde/telekom/epub/ui/activities/menu/NpsBaseView;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "noVal",
        "",
        "yesVal",
        "initViews",
        "",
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
.field private final noVal:I

.field private final yesVal:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 9
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 11
    iput p2, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->noVal:I

    const-string/jumbo p2, "yesno"

    .line 14
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->setNpsType(Ljava/lang/String;)V

    .line 15
    move-object p2, p0

    check-cast p2, Landroid/view/ViewGroup;

    const v0, 0x7f0b00f4

    invoke-static {p1, v0, p2}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 16
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->initViews()V

    return-void
.end method

.method public static final synthetic access$getNoVal$p(Lde/telekom/epub/ui/activities/menu/NpsYesNoView;)I
    .locals 0

    .line 9
    iget p0, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->noVal:I

    return p0
.end method

.method public static final synthetic access$getYesVal$p(Lde/telekom/epub/ui/activities/menu/NpsYesNoView;)I
    .locals 0

    .line 9
    iget p0, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->yesVal:I

    return p0
.end method

.method private final initViews()V
    .locals 3

    .line 20
    sget v0, Lde/telekom/epub/R$id;->toggleYes:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomToggleButton;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e03c4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "context.getString(R.string.nps_component_yes)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->setTitle(Ljava/lang/String;)V

    .line 21
    sget v0, Lde/telekom/epub/R$id;->toggleNo:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomToggleButton;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e03c3

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "context.getString(R.string.nps_component_no)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->setTitle(Ljava/lang/String;)V

    .line 23
    sget v0, Lde/telekom/epub/R$id;->toggleYes:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomToggleButton;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$1;-><init>(Lde/telekom/epub/ui/activities/menu/NpsYesNoView;)V

    check-cast v1, Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->setToggleListener(Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;)V

    .line 33
    sget v0, Lde/telekom/epub/R$id;->toggleNo:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomToggleButton;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;-><init>(Lde/telekom/epub/ui/activities/menu/NpsYesNoView;)V

    check-cast v1, Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->setToggleListener(Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;)V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 0

    return-void
.end method
