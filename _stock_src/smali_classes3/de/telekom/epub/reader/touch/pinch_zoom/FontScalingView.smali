.class public Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;
.super Landroid/widget/LinearLayout;
.source "FontScalingView.java"


# instance fields
.field private font_L:Landroid/widget/TextView;

.field private font_M:Landroid/widget/TextView;

.field private font_S:Landroid/widget/TextView;

.field private font_XL:Landroid/widget/TextView;

.field private font_XS:Landroid/widget/TextView;

.field private font_XXL:Landroid/widget/TextView;

.field private font_XXS:Landroid/widget/TextView;

.field private font_XXXL:Landroid/widget/TextView;

.field private font_XXXXL:Landroid/widget/TextView;

.field private font_ZXXXXL:Landroid/widget/TextView;

.field private font_ZZXXXXL:Landroid/widget/TextView;

.field private layoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 32
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->layoutInflater:Landroid/view/LayoutInflater;

    .line 33
    invoke-direct {p0}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->initViews()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->layoutInflater:Landroid/view/LayoutInflater;

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->initViews()V

    return-void
.end method

.method private initViews()V
    .locals 2

    .line 44
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->layoutInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0b00f9

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080481

    .line 45
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXS:Landroid/widget/TextView;

    const v1, 0x7f08047f

    .line 46
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XS:Landroid/widget/TextView;

    const v1, 0x7f08047d

    .line 47
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_S:Landroid/widget/TextView;

    const v1, 0x7f08047c

    .line 48
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_M:Landroid/widget/TextView;

    const v1, 0x7f08047b

    .line 49
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_L:Landroid/widget/TextView;

    const v1, 0x7f08047e

    .line 50
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XL:Landroid/widget/TextView;

    const v1, 0x7f080480

    .line 51
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXL:Landroid/widget/TextView;

    const v1, 0x7f080482

    .line 52
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXXL:Landroid/widget/TextView;

    const v1, 0x7f080483

    .line 53
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXXXL:Landroid/widget/TextView;

    const v1, 0x7f080484

    .line 54
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZXXXXL:Landroid/widget/TextView;

    const v1, 0x7f080485

    .line 55
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZZXXXXL:Landroid/widget/TextView;

    .line 57
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_EXTRA_LARGE_FONT()Z

    move-result v0

    if-nez v0, :cond_0

    .line 58
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZXXXXL:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 59
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZZXXXXL:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private resetPressedState()V
    .locals 2

    .line 64
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXS:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 65
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XS:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 66
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_S:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_M:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_L:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 69
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XL:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 70
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXL:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXXL:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 72
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXXXL:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 73
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZXXXXL:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 74
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZZXXXXL:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPressed(Z)V

    return-void
.end method


# virtual methods
.method public setCurrentHighlightedActive(Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;)V
    .locals 1

    .line 79
    invoke-direct {p0}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->resetPressedState()V

    .line 81
    sget-object v0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView$1;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$FontSizeOptions:[I

    invoke-virtual {p1}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 113
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZZXXXXL:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 110
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_ZXXXXL:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 107
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXXXL:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 104
    :pswitch_3
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXXL:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 101
    :pswitch_4
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXL:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 98
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XL:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 95
    :pswitch_6
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_L:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 92
    :pswitch_7
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_M:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 89
    :pswitch_8
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_S:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 86
    :pswitch_9
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XS:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_0

    .line 83
    :pswitch_a
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->font_XXS:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
