.class public final Lde/telekom/epub/ui/chess/ChessHistoryActivity;
.super Landroid/app/Activity;
.source "ChessHistoryActivity.java"


# static fields
.field private static final PAGE_SIZE:I = 0x5

.field private static final TAG:Ljava/lang/String; = "TOLINO_CHESS"


# instance fields
.field private header:Lde/telekom/epub/ui/chess/ChessHeader;

.field private final history:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessStore$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private historyList:Landroid/widget/LinearLayout;

.field private nextButton:Landroid/widget/TextView;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private prevButton:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    .line 28
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I
    .registers 1

    .line 18
    iget p0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    return p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/chess/ChessHistoryActivity;I)I
    .registers 2

    .line 18
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    return p1
.end method

.method static synthetic access$108(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I
    .registers 3

    .line 18
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    return v0
.end method

.method static synthetic access$110(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I
    .registers 3

    .line 18
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    return v0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)V
    .registers 1

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->render()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)I
    .registers 1

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->pageCount()I

    move-result p0

    return p0
.end method

.method private pageCount()I
    .registers 3

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private render()V
    .registers 17

    .line 111
    move-object/from16 v0, p0

    iget-object v1, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->historyList:Landroid/widget/LinearLayout;

    if-nez v1, :cond_7

    return-void

    .line 112
    :cond_7
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->pageCount()I

    move-result v1

    .line 113
    iget v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    if-lt v2, v1, :cond_13

    add-int/lit8 v2, v1, -0x1

    iput v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    .line 114
    :cond_13
    iget v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    const/4 v3, 0x0

    if-gez v2, :cond_1a

    iput v3, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    .line 115
    :cond_1a
    iget-object v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 117
    iget-object v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    if-eqz v2, :cond_5b

    .line 118
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 119
    const-string v6, "No games played yet."

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    const/4 v6, 0x2

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v2, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 121
    const v6, -0xbbbbbc

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 122
    const/16 v6, 0x11

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 123
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 124
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    iget-object v4, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    goto/16 :goto_148

    .line 128
    :cond_5b
    const-string v2, "chess_history_card"

    const-string v6, "layout"

    invoke-static {v0, v2, v6}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 129
    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    .line 130
    iget v7, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    const/4 v8, 0x5

    mul-int/lit8 v7, v7, 0x5

    .line 131
    const/4 v9, 0x0

    :goto_6d
    if-ge v9, v8, :cond_148

    .line 132
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 134
    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v0, v11}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 135
    add-int v11, v7, v9

    .line 136
    iget-object v12, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v11, v12, :cond_134

    if-eqz v2, :cond_134

    .line 137
    iget-object v12, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2, v12, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v12

    .line 138
    invoke-virtual {v12, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    iget-object v10, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lde/telekom/epub/ui/chess/ChessStore$Entry;

    .line 140
    nop

    .line 141
    const-string v11, "chess_card_mode"

    invoke-static {v0, v11}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    .line 140
    invoke-virtual {v12, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 142
    nop

    .line 143
    const-string v13, "chess_card_result"

    invoke-static {v0, v13}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v13

    .line 142
    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    .line 144
    nop

    .line 145
    const-string v14, "chess_card_color"

    invoke-static {v0, v14}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v14

    .line 144
    invoke-virtual {v12, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    .line 146
    nop

    .line 147
    const-string v15, "chess_card_moves"

    invoke-static {v0, v15}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v15

    .line 146
    invoke-virtual {v12, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    .line 148
    nop

    .line 149
    const-string v3, "chess_card_date"

    invoke-static {v0, v3}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 148
    invoke-virtual {v12, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 150
    if-eqz v11, :cond_e3

    invoke-virtual {v10}, Lde/telekom/epub/ui/chess/ChessStore$Entry;->modeLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    :cond_e3
    if-eqz v13, :cond_ec

    invoke-virtual {v10}, Lde/telekom/epub/ui/chess/ChessStore$Entry;->resultLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    :cond_ec
    if-eqz v14, :cond_108

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Color: "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v10}, Lde/telekom/epub/ui/chess/ChessStore$Entry;->colorLabel()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    :cond_108
    if-eqz v15, :cond_122

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v11, v10, Lde/telekom/epub/ui/chess/ChessStore$Entry;->moves:I

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, " moves"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    :cond_122
    if-eqz v3, :cond_12b

    invoke-virtual {v10}, Lde/telekom/epub/ui/chess/ChessStore$Entry;->dateLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    :cond_12b
    invoke-static {v12}, Lde/telekom/epub/ui/chess/ChessUi;->applyCrispText(Landroid/view/View;)V

    .line 156
    iget-object v3, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    goto :goto_141

    .line 158
    :cond_134
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v3, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    iget-object v4, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    :goto_141
    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    goto/16 :goto_6d

    .line 165
    :cond_148
    :goto_148
    iget-object v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->pageLabel:Landroid/widget/TextView;

    const/4 v3, 0x1

    if-eqz v2, :cond_170

    .line 166
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Page "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    add-int/2addr v5, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    :cond_170
    iget-object v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->prevButton:Landroid/widget/TextView;

    if-eqz v2, :cond_17e

    iget v4, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    if-lez v4, :cond_17a

    const/4 v4, 0x1

    goto :goto_17b

    :cond_17a
    const/4 v4, 0x0

    :goto_17b
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 169
    :cond_17e
    iget-object v2, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->nextButton:Landroid/widget/TextView;

    if-eqz v2, :cond_18c

    iget v4, v0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->page:I

    sub-int/2addr v1, v3

    if-ge v4, v1, :cond_188

    goto :goto_189

    :cond_188
    const/4 v3, 0x0

    :goto_189
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 170
    :cond_18c
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 32
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 33
    const-string p1, "activity_chess_history"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 34
    const-string v0, "TOLINO_CHESS"

    if-nez p1, :cond_18

    .line 35
    const-string p1, "activity_chess_history layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->finish()V

    .line 37
    return-void

    .line 39
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->setContentView(I)V

    .line 41
    const-string p1, "chess_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 42
    const-string v1, "chess_history_list"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->historyList:Landroid/widget/LinearLayout;

    .line 43
    const-string v1, "chess_page_label"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->pageLabel:Landroid/widget/TextView;

    .line 44
    const-string v1, "chess_prev"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->prevButton:Landroid/widget/TextView;

    .line 45
    const-string v1, "chess_next"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->nextButton:Landroid/widget/TextView;

    .line 47
    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessUi;->applyCrispText(Landroid/view/View;)V

    .line 49
    new-instance p1, Lde/telekom/epub/ui/chess/ChessHeader;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/chess/ChessHeader;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    .line 50
    invoke-virtual {p1}, Lde/telekom/epub/ui/chess/ChessHeader;->bind()V

    .line 51
    const-string p1, "chess_clear"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 52
    new-instance v1, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity$1;-><init>(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 69
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->prevButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessHistoryActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity$2;-><init>(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 78
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->nextButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity$3;-><init>(Lde/telekom/epub/ui/chess/ChessHistoryActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 89
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessStore;->loadHistory(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->render()V

    .line 91
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "history open count="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 102
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessHeader;->pause()V

    .line 104
    :cond_a
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 96
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 97
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHistoryActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessHeader;->resume()V

    .line 98
    :cond_a
    return-void
.end method
