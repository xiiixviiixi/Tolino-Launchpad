.class public final Lde/telekom/epub/ui/chess/ChessActivity;
.super Landroid/app/Activity;
.source "ChessActivity.java"


# static fields
.field public static final EXTRA_COLOR:Ljava/lang/String; = "color"

.field public static final EXTRA_DIFFICULTY:Ljava/lang/String; = "difficulty"

.field public static final EXTRA_MODE:Ljava/lang/String; = "mode"

.field private static final TAG:Ljava/lang/String; = "TOLINO_CHESS"


# instance fields
.field private colorBlack:Landroid/widget/TextView;

.field private colorWhite:Landroid/widget/TextView;

.field private cpuOptions:Landroid/view/View;

.field private diffEasy:Landroid/widget/TextView;

.field private diffHard:Landroid/widget/TextView;

.field private diffMed:Landroid/widget/TextView;

.field private difficulty:Ljava/lang/String;

.field private header:Lde/telekom/epub/ui/chess/ChessHeader;

.field private modeCpu:Landroid/widget/TextView;

.field private modeTwo:Landroid/widget/TextView;

.field private playerColor:I

.field private recentList:Landroid/widget/LinearLayout;

.field private rootView:Landroid/view/View;

.field private vsCpu:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    .line 38
    const-string v1, "med"

    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    .line 39
    iput v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->playerColor:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/chess/ChessActivity;Z)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->setMode(Z)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/chess/ChessActivity;Ljava/lang/String;)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->setDifficulty(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/chess/ChessActivity;I)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->setPlayerColor(I)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/chess/ChessActivity;)V
    .registers 1

    .line 19
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessActivity;->startGame()V

    return-void
.end method

.method private renderRecent()V
    .registers 14

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->recentList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 191
    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 192
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessStore;->loadHistory(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_46

    .line 194
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 195
    const-string v1, "No finished games yet."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    const/4 v1, 0x2

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v0, v1, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 197
    const v1, -0xbbbbbc

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 198
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 199
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 200
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->recentList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    return-void

    .line 205
    :cond_46
    const-string v1, "chess_recent_card"

    const-string v5, "layout"

    invoke-static {p0, v1, v5}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 206
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    .line 207
    const/4 v6, 0x0

    :goto_53
    const/4 v7, 0x3

    if-ge v6, v7, :cond_eb

    .line 208
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 210
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {p0, v8}, Lde/telekom/epub/ui/chess/ChessUi;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 211
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v6, v8, :cond_da

    if-eqz v1, :cond_da

    .line 212
    iget-object v8, p0, Lde/telekom/epub/ui/chess/ChessActivity;->recentList:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1, v8, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v8

    .line 213
    invoke-virtual {v8, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/chess/ChessStore$Entry;

    .line 215
    nop

    .line 216
    const-string v9, "chess_recent_result"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9

    .line 215
    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 217
    nop

    .line 218
    const-string v10, "chess_recent_detail"

    invoke-static {p0, v10}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v10

    .line 217
    invoke-virtual {v8, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 219
    if-eqz v9, :cond_9d

    invoke-virtual {v7}, Lde/telekom/epub/ui/chess/ChessStore$Entry;->resultLabel()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    :cond_9d
    if-eqz v10, :cond_d1

    .line 221
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Lde/telekom/epub/ui/chess/ChessStore$Entry;->modeLabel()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "  |  "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v7}, Lde/telekom/epub/ui/chess/ChessStore$Entry;->colorLabel()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v7, v7, Lde/telekom/epub/ui/chess/ChessStore$Entry;->moves:I

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " moves"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    :cond_d1
    invoke-static {v8}, Lde/telekom/epub/ui/chess/ChessUi;->applyCrispText(Landroid/view/View;)V

    .line 225
    iget-object v7, p0, Lde/telekom/epub/ui/chess/ChessActivity;->recentList:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    goto :goto_e7

    .line 227
    :cond_da
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 228
    invoke-virtual {v8, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    iget-object v7, p0, Lde/telekom/epub/ui/chess/ChessActivity;->recentList:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    :goto_e7
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_53

    .line 232
    :cond_eb
    return-void
.end method

.method private setDifficulty(Ljava/lang/String;)V
    .registers 4

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 153
    :cond_9
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    .line 154
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessActivity;->updateStyles()V

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "difficulty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_CHESS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return-void
.end method

.method private setMode(Z)V
    .registers 4

    .line 145
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 146
    :cond_5
    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    .line 147
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessActivity;->updateStyles()V

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_1a

    const-string p1, "cpu"

    goto :goto_1c

    :cond_1a
    const-string p1, "2p"

    :goto_1c
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_CHESS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    return-void
.end method

.method private setPlayerColor(I)V
    .registers 4

    .line 159
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->playerColor:I

    if-ne v0, p1, :cond_5

    return-void

    .line 160
    :cond_5
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->playerColor:I

    .line 161
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessActivity;->updateStyles()V

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "color="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1b

    const-string p1, "white"

    goto :goto_1d

    :cond_1b
    const-string p1, "black"

    :goto_1d
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_CHESS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    return-void
.end method

.method private startGame()V
    .registers 9

    .line 179
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/chess/ChessGameActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 180
    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    const-string v2, "cpu"

    const-string v3, "2p"

    if-eqz v1, :cond_11

    move-object v1, v2

    goto :goto_12

    :cond_11
    move-object v1, v3

    :goto_12
    const-string v4, "mode"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 181
    const-string v1, "difficulty"

    iget-object v4, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 182
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->playerColor:I

    const-string v4, "black"

    const-string v5, "white"

    const/4 v6, -0x1

    if-ne v1, v6, :cond_29

    move-object v1, v4

    goto :goto_2a

    :cond_29
    move-object v1, v5

    :goto_2a
    const-string v7, "color"

    invoke-virtual {v0, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 183
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/chess/ChessActivity;->startActivity(Landroid/content/Intent;)V

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start game mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    if-eqz v1, :cond_42

    goto :goto_43

    :cond_42
    move-object v2, v3

    :goto_43
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " difficulty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " color="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 186
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->playerColor:I

    if-ne v1, v6, :cond_5e

    goto :goto_5f

    :cond_5e
    move-object v4, v5

    :goto_5f
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 184
    const-string v1, "TOLINO_CHESS"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    return-void
.end method

.method private updateStyles()V
    .registers 6

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->modeCpu:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    iget-boolean v1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 167
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->modeTwo:Landroid/widget/TextView;

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    iget-boolean v2, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    xor-int/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 168
    :cond_14
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->cpuOptions:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v0, :cond_24

    .line 169
    iget-boolean v3, p0, Lde/telekom/epub/ui/chess/ChessActivity;->vsCpu:Z

    if-eqz v3, :cond_1f

    const/4 v3, 0x0

    goto :goto_21

    :cond_1f
    const/16 v3, 0x8

    :goto_21
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 171
    :cond_24
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffEasy:Landroid/widget/TextView;

    if-eqz v0, :cond_33

    const-string v3, "easy"

    iget-object v4, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 172
    :cond_33
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffMed:Landroid/widget/TextView;

    if-eqz v0, :cond_42

    const-string v3, "med"

    iget-object v4, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 173
    :cond_42
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffHard:Landroid/widget/TextView;

    if-eqz v0, :cond_51

    const-string v3, "hard"

    iget-object v4, p0, Lde/telekom/epub/ui/chess/ChessActivity;->difficulty:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 174
    :cond_51
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->colorWhite:Landroid/widget/TextView;

    if-eqz v0, :cond_5f

    iget v3, p0, Lde/telekom/epub/ui/chess/ChessActivity;->playerColor:I

    if-ne v3, v1, :cond_5b

    const/4 v3, 0x1

    goto :goto_5c

    :cond_5b
    const/4 v3, 0x0

    :goto_5c
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 175
    :cond_5f
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->colorBlack:Landroid/widget/TextView;

    if-eqz v0, :cond_6d

    iget v3, p0, Lde/telekom/epub/ui/chess/ChessActivity;->playerColor:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_69

    goto :goto_6a

    :cond_69
    const/4 v1, 0x0

    :goto_6a
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 176
    :cond_6d
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 43
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 44
    const-string p1, "activity_chess"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 45
    const-string v0, "TOLINO_CHESS"

    if-nez p1, :cond_18

    .line 46
    const-string p1, "activity_chess layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessActivity;->finish()V

    .line 48
    return-void

    .line 50
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->setContentView(I)V

    .line 52
    const-string p1, "chess_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->rootView:Landroid/view/View;

    .line 53
    const-string p1, "chess_cpu_options"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->cpuOptions:Landroid/view/View;

    .line 54
    const-string p1, "chess_mode_cpu"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->modeCpu:Landroid/widget/TextView;

    .line 55
    const-string p1, "chess_mode_2p"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->modeTwo:Landroid/widget/TextView;

    .line 56
    const-string p1, "chess_diff_easy"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffEasy:Landroid/widget/TextView;

    .line 57
    const-string p1, "chess_diff_med"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffMed:Landroid/widget/TextView;

    .line 58
    const-string p1, "chess_diff_hard"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffHard:Landroid/widget/TextView;

    .line 59
    const-string p1, "chess_color_white"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->colorWhite:Landroid/widget/TextView;

    .line 60
    const-string p1, "chess_color_black"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->colorBlack:Landroid/widget/TextView;

    .line 61
    const-string p1, "chess_recent_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->recentList:Landroid/widget/LinearLayout;

    .line 63
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->rootView:Landroid/view/View;

    invoke-static {p1}, Lde/telekom/epub/ui/chess/ChessUi;->applyCrispText(Landroid/view/View;)V

    .line 65
    new-instance p1, Lde/telekom/epub/ui/chess/ChessHeader;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/chess/ChessHeader;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    .line 66
    invoke-virtual {p1}, Lde/telekom/epub/ui/chess/ChessHeader;->bind()V

    .line 68
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->modeCpu:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$1;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 74
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->modeTwo:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$2;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 80
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffEasy:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$3;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 86
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffMed:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$4;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 92
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->diffHard:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$5;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 98
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->colorWhite:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$6;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 104
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessActivity;->colorBlack:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$7;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 111
    const-string p1, "chess_start"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 112
    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$8;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 118
    const-string p1, "chess_view_all"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/chess/ChessActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 119
    new-instance v1, Lde/telekom/epub/ui/chess/ChessActivity$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessActivity$9;-><init>(Lde/telekom/epub/ui/chess/ChessActivity;)V

    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 127
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessActivity;->updateStyles()V

    .line 128
    const-string p1, "open"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 140
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessHeader;->pause()V

    .line 142
    :cond_a
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 133
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessActivity;->header:Lde/telekom/epub/ui/chess/ChessHeader;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/ui/chess/ChessHeader;->resume()V

    .line 135
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessActivity;->renderRecent()V

    .line 136
    return-void
.end method
