.class final Lde/telekom/epub/ui/chess/ChessDialogs;
.super Ljava/lang/Object;
.source "ChessDialogs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildCard(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 6

    .line 49
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 50
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 51
    const-string v1, "chess_dialog_bg"

    const-string v2, "drawable"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 52
    if-eqz v1, :cond_16

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 53
    :cond_16
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 54
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 53
    invoke-virtual {v0, v2, v1, v4, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 55
    return-object v0
.end method

.method private static createDialog(Landroid/content/Context;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;
    .registers 7

    .line 24
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 25
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 26
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 27
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 29
    :cond_1c
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 30
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 31
    invoke-virtual {v1, p0, p0, p0, p0}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 32
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p0, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 35
    invoke-virtual {v0, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 36
    invoke-virtual {v0, p2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 37
    return-object v0
.end method

.method private static makeButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 6

    .line 69
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 72
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 73
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 74
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 75
    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 76
    if-eqz p2, :cond_2f

    const-string p1, "chess_primary_bg"

    goto :goto_31

    :cond_2f
    const-string p1, "chess_button_bg"

    :goto_31
    const-string v1, "drawable"

    invoke-static {p0, p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 77
    if-eqz p1, :cond_3c

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 78
    :cond_3c
    if-eqz p2, :cond_41

    const-string p1, "chess_primary_text"

    goto :goto_43

    :cond_41
    const-string p1, "chess_button_text"

    :goto_43
    const-string p2, "color"

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 79
    if-eqz p1, :cond_56

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 80
    :cond_56
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 81
    return-object v0
.end method

.method private static makeText(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;
    .registers 6

    .line 59
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 62
    if-eqz p3, :cond_13

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 63
    :cond_13
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 65
    return-object v0
.end method

.method static showConfirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 13

    .line 86
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessDialogs;->buildCard(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 87
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41a00000    # 20.0f

    const/4 v3, 0x1

    invoke-static {p0, p1, v2, v3, v1}, Lde/telekom/epub/ui/chess/ChessDialogs;->makeText(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    const p1, -0xbbbbbc

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, 0x0

    invoke-static {p0, p2, v1, v2, p1}, Lde/telekom/epub/ui/chess/ChessDialogs;->makeText(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p1

    .line 90
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {p2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 92
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 93
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 96
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 99
    invoke-static {p0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 100
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    invoke-static {p0, v0, v3}, Lde/telekom/epub/ui/chess/ChessDialogs;->createDialog(Landroid/content/Context;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object p2

    .line 103
    const/high16 v0, 0x42400000    # 48.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v0

    const/16 v1, 0x40

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 105
    invoke-static {p0, p4, v2}, Lde/telekom/epub/ui/chess/ChessDialogs;->makeButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p4

    .line 106
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 107
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p0, v5}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 108
    invoke-virtual {p1, p4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance v1, Lde/telekom/epub/ui/chess/ChessDialogs$1;

    invoke-direct {v1, p2}, Lde/telekom/epub/ui/chess/ChessDialogs$1;-><init>(Landroid/app/Dialog;)V

    invoke-static {p4, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 116
    invoke-static {p0, p3, v3}, Lde/telekom/epub/ui/chess/ChessDialogs;->makeButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p3

    .line 117
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p4, v2, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 118
    invoke-static {p0, v5}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 119
    invoke-virtual {p1, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance p0, Lde/telekom/epub/ui/chess/ChessDialogs$2;

    invoke-direct {p0, p2, p5}, Lde/telekom/epub/ui/chess/ChessDialogs$2;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-static {p3, p0}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 128
    invoke-static {p2}, Lde/telekom/epub/ui/chess/ChessDialogs;->showWide(Landroid/app/Dialog;)V

    .line 129
    return-void
.end method

.method static showPromotion(Landroid/content/Context;Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;)V
    .registers 15

    .line 132
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessDialogs;->buildCard(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 133
    const/4 v1, 0x1

    const/high16 v2, -0x1000000

    const-string v3, "Promote pawn to"

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v3, v4, v1, v2}, Lde/telekom/epub/ui/chess/ChessDialogs;->makeText(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 136
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 137
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 139
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 140
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/chess/ChessDialogs;->createDialog(Landroid/content/Context;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v0

    .line 143
    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/16 v4, 0x40

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 144
    const-string v4, "Bishop"

    const-string v5, "Knight"

    const-string v6, "Queen"

    const-string v7, "Rook"

    filled-new-array {v6, v7, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 145
    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x5

    const/4 v8, 0x4

    filled-new-array {v7, v8, v5, v6}, [I

    move-result-object v5

    .line 147
    const/4 v6, 0x0

    :goto_52
    if-ge v6, v8, :cond_7f

    .line 148
    aget v7, v5, v6

    .line 149
    aget-object v9, v4, v6

    invoke-static {p0, v9, v2}, Lde/telekom/epub/ui/chess/ChessDialogs;->makeButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    .line 150
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 151
    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {p0, v11}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 152
    invoke-static {p0, v11}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 153
    invoke-virtual {v1, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v10, Lde/telekom/epub/ui/chess/ChessDialogs$3;

    invoke-direct {v10, v0, p1, v7}, Lde/telekom/epub/ui/chess/ChessDialogs$3;-><init>(Landroid/app/Dialog;Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;I)V

    invoke-static {v9, v10}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 147
    add-int/lit8 v6, v6, 0x1

    goto :goto_52

    .line 162
    :cond_7f
    invoke-static {v0}, Lde/telekom/epub/ui/chess/ChessDialogs;->showWide(Landroid/app/Dialog;)V

    .line 163
    return-void
.end method

.method private static showWide(Landroid/app/Dialog;)V
    .registers 3

    .line 41
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 42
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 43
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-virtual {p0, v0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 46
    :cond_12
    return-void
.end method
