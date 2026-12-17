.class public final Lde/telekom/epub/ui/views/TelekomToggleButton;
.super Landroid/widget/LinearLayout;
.source "TelekomToggleButton.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001:\u0001\u0019B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\u000f\u001a\u00020\u0010H\u0002J\u000e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0007\u001a\u00020\u0008J\u0006\u0010\u0012\u001a\u00020\u0010J\u0008\u0010\u0013\u001a\u00020\u0010H\u0002J\u000e\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\u0016J\u000e\u0010\u0017\u001a\u00020\u00102\u0006\u0010\u0018\u001a\u00020\u000eR\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lde/telekom/epub/ui/views/TelekomToggleButton;",
        "Landroid/widget/LinearLayout;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "active",
        "",
        "getActive",
        "()Z",
        "setActive",
        "(Z)V",
        "mToggleListener",
        "Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;",
        "initViews",
        "",
        "onToggleEvent",
        "resetActiveToggle",
        "resetNotActiveToggle",
        "setTitle",
        "title",
        "",
        "setToggleListener",
        "toggleListener",
        "OnToggleListener",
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

.field private mToggleListener:Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 9
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 14
    move-object p2, p0

    check-cast p2, Landroid/view/ViewGroup;

    const v0, 0x7f0b013c

    invoke-static {p1, v0, p2}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->initViews()V

    return-void
.end method

.method private final initViews()V
    .locals 2

    .line 49
    sget v0, Lde/telekom/epub/R$id;->btnNotActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/views/-$$Lambda$TelekomToggleButton$RQXtOGCiCEWO-pj-Seoi5FV2PYA;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/-$$Lambda$TelekomToggleButton$RQXtOGCiCEWO-pj-Seoi5FV2PYA;-><init>(Lde/telekom/epub/ui/views/TelekomToggleButton;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    sget v0, Lde/telekom/epub/R$id;->btnActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/views/-$$Lambda$TelekomToggleButton$64ZAiOOdMUFz9zGMHHs_GYjJfqw;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/-$$Lambda$TelekomToggleButton$64ZAiOOdMUFz9zGMHHs_GYjJfqw;-><init>(Lde/telekom/epub/ui/views/TelekomToggleButton;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final initViews$lambda-0(Lde/telekom/epub/ui/views/TelekomToggleButton;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->resetNotActiveToggle()V

    .line 51
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->getActive()Z

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->onToggleEvent(Z)V

    return-void
.end method

.method private static final initViews$lambda-1(Lde/telekom/epub/ui/views/TelekomToggleButton;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->resetActiveToggle()V

    .line 56
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->getActive()Z

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->onToggleEvent(Z)V

    return-void
.end method

.method public static synthetic lambda$64ZAiOOdMUFz9zGMHHs_GYjJfqw(Lde/telekom/epub/ui/views/TelekomToggleButton;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->initViews$lambda-1(Lde/telekom/epub/ui/views/TelekomToggleButton;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$RQXtOGCiCEWO-pj-Seoi5FV2PYA(Lde/telekom/epub/ui/views/TelekomToggleButton;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/views/TelekomToggleButton;->initViews$lambda-0(Lde/telekom/epub/ui/views/TelekomToggleButton;Landroid/view/View;)V

    return-void
.end method

.method private final resetNotActiveToggle()V
    .locals 2

    .line 43
    sget v0, Lde/telekom/epub/R$id;->btnNotActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 44
    sget v0, Lde/telekom/epub/R$id;->btnActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/TelekomToggleButton;->active:Z

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 0

    return-void
.end method

.method public final getActive()Z
    .locals 1

    .line 11
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/TelekomToggleButton;->active:Z

    return v0
.end method

.method public final onToggleEvent(Z)V
    .locals 1

    .line 23
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomToggleButton;->mToggleListener:Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0, p1}, Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;->onToggle(Z)V

    :goto_0
    return-void
.end method

.method public final resetActiveToggle()V
    .locals 2

    .line 37
    sget v0, Lde/telekom/epub/R$id;->btnActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 38
    sget v0, Lde/telekom/epub/R$id;->btnNotActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 39
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/TelekomToggleButton;->active:Z

    return-void
.end method

.method public final setActive(Z)V
    .locals 0

    .line 11
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/TelekomToggleButton;->active:Z

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    sget v0, Lde/telekom/epub/R$id;->btnActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 33
    sget v0, Lde/telekom/epub/R$id;->btnNotActive:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setToggleListener(Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;)V
    .locals 1

    const-string v0, "toggleListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    iput-object p1, p0, Lde/telekom/epub/ui/views/TelekomToggleButton;->mToggleListener:Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;

    return-void
.end method
