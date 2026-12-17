.class public Lde/telekom/epub/ui/views/FontScalingView;
.super Landroid/widget/LinearLayout;
.source "FontScalingView.java"


# instance fields
.field private hasAllFontSizeOptions:Z

.field private txtView1:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView10:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView11:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView2:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView3:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView4:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView5:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView6:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView7:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView8:Lde/telekom/epub/ui/views/TelekomTextView;

.field private txtView9:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 28
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->hasAllFontSizeOptions:Z

    .line 37
    invoke-direct {p0}, Lde/telekom/epub/ui/views/FontScalingView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 28
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->hasAllFontSizeOptions:Z

    .line 49
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_EXTRA_LARGE_FONT()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->hasAllFontSizeOptions:Z

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/views/FontScalingView;->init()V

    return-void
.end method

.method private init()V
    .locals 2

    .line 55
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/FontScalingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b0150

    .line 56
    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080333

    .line 58
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView1:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080334

    .line 59
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView2:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080335

    .line 60
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView3:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080336

    .line 61
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView4:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080337

    .line 62
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView5:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080338

    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView6:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080339

    .line 64
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView7:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f08033a

    .line 65
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView8:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f08033b

    .line 66
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView9:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080331

    .line 67
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView10:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080332

    .line 68
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView11:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 69
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->hasAllFontSizeOptions:Z

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView10:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView11:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public setCurrentHighlightedActive(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    .locals 2

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView1:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView2:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView3:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView4:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 81
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView5:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView6:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView7:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView8:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView9:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 86
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->hasAllFontSizeOptions:Z

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView10:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView11:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 90
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/views/FontScalingView$1;->$SwitchMap$de$telekom$epub$ui$types$FontSizeCategory:[I

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 122
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView11:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 119
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView10:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 116
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView9:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 113
    :pswitch_3
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView8:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 110
    :pswitch_4
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView7:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 107
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView6:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 104
    :pswitch_6
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView5:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 101
    :pswitch_7
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView4:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 98
    :pswitch_8
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView3:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 95
    :pswitch_9
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView2:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    goto :goto_0

    .line 92
    :pswitch_a
    iget-object p1, p0, Lde/telekom/epub/ui/views/FontScalingView;->txtView1:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setPressed(Z)V

    .line 126
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/FontScalingView;->invalidate()V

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
