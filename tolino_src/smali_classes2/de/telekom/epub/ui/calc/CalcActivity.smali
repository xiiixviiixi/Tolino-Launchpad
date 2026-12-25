.class public final Lde/telekom/epub/ui/calc/CalcActivity;
.super Landroid/app/Activity;
.source "CalcActivity.java"


# static fields
.field private static final MAX_HISTORY:I = 0xc8

.field private static final PAGE_SIZE:I = 0x5

.field private static final TAG:Ljava/lang/String; = "TOLINO_CALC"


# instance fields
.field private batteryIcon:Landroid/widget/ImageView;

.field private calcPage:Landroid/view/View;

.field private clearBg:I

.field private clearButton:Landroid/widget/TextView;

.field private clearConfirmBg:I

.field private clearConfirmText:I

.field private clearText:I

.field private confirmClear:Z

.field private displayBox:Landroid/view/View;

.field private final engine:Lde/telekom/epub/ui/calc/CalcEngine;

.field private exprView:Landroid/widget/TextView;

.field private histCount:Landroid/widget/TextView;

.field private histPage:I

.field private final history:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/calc/CalcStore$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private historyList:Landroid/widget/LinearLayout;

.field private historyMode:Z

.field private historyPage:Landroid/view/View;

.field private memBadge:Landroid/widget/TextView;

.field private memTag:Landroid/widget/TextView;

.field private memoryRow:Landroid/view/View;

.field private nextButton:Landroid/view/View;

.field private pageLabel:Landroid/widget/TextView;

.field private prevButton:Landroid/view/View;

.field private resultView:Landroid/widget/TextView;

.field private rootView:Landroid/view/View;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private tabCalc:Landroid/widget/TextView;

.field private tabHistory:Landroid/widget/TextView;

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 61
    new-instance v0, Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-direct {v0}, Lde/telekom/epub/ui/calc/CalcEngine;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    .line 64
    iput v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    .line 65
    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/calc/CalcActivity;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->fitReadout()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/calc/CalcActivity;)Landroid/view/View;
    .registers 1

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/calc/CalcActivity;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/calc/CalcActivity;Ljava/lang/String;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->handleKey(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/calc/CalcActivity;Ljava/lang/String;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->handleMemory(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/calc/CalcActivity;Lde/telekom/epub/ui/calc/CalcStore$Entry;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->openHistoryEntry(Lde/telekom/epub/ui/calc/CalcStore$Entry;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/calc/CalcActivity;)Z
    .registers 1

    .line 31
    iget-boolean p0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/calc/CalcActivity;Z)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->setMode(Z)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/calc/CalcActivity;)Z
    .registers 1

    .line 31
    iget-boolean p0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z

    return p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/calc/CalcActivity;Z)Z
    .registers 2

    .line 31
    iput-boolean p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/calc/CalcActivity;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateClearButton()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/calc/CalcActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/calc/CalcActivity;)I
    .registers 1

    .line 31
    iget p0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    return p0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/calc/CalcActivity;I)I
    .registers 2

    .line 31
    iput p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    return p1
.end method

.method static synthetic access$708(Lde/telekom/epub/ui/calc/CalcActivity;)I
    .registers 3

    .line 31
    iget v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    return v0
.end method

.method static synthetic access$710(Lde/telekom/epub/ui/calc/CalcActivity;)I
    .registers 3

    .line 31
    iget v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    return v0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/calc/CalcActivity;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->renderHistory()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/calc/CalcActivity;)I
    .registers 1

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->pageCount()I

    move-result p0

    return p0
.end method

.method private applyLightButton()V
    .registers 7

    .line 265
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 266
    const-string v1, "apply"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    .line 269
    goto :goto_36

    .line 267
    :catchall_1d
    move-exception v0

    .line 268
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CALC"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    :goto_36
    return-void
.end method

.method private applyTabStyles()V
    .registers 3

    .line 461
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->tabCalc:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    iget-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 462
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->tabHistory:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    iget-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 463
    :cond_14
    return-void
.end method

.method private bindKey(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 343
    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 344
    new-instance v0, Lde/telekom/epub/ui/calc/CalcActivity$10;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/calc/CalcActivity$10;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 350
    return-void
.end method

.method private bindMem(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 353
    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 354
    new-instance v0, Lde/telekom/epub/ui/calc/CalcActivity$11;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/calc/CalcActivity$11;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 360
    return-void
.end method

.method private fitReadout()V
    .registers 5

    .line 432
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->resultView:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->displayBox:Landroid/view/View;

    if-nez v1, :cond_9

    goto :goto_11

    .line 433
    :cond_9
    const/high16 v2, 0x42380000    # 46.0f

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/calc/CalcUi;->fitText(Landroid/widget/TextView;Landroid/view/View;FF)V

    .line 434
    return-void

    .line 432
    :cond_11
    :goto_11
    return-void
.end method

.method private handleKey(Ljava/lang/String;)V
    .registers 7

    .line 363
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1e

    .line 364
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 365
    const/16 v3, 0x30

    if-lt v0, v3, :cond_1e

    const/16 v4, 0x39

    if-gt v0, v4, :cond_1e

    .line 366
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    sub-int/2addr v0, v3

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/calc/CalcEngine;->inputDigit(I)V

    .line 367
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateDisplay()V

    .line 368
    return-void

    .line 371
    :cond_1e
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 372
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->inputDot()V

    goto/16 :goto_f4

    .line 373
    :cond_2d
    const-string v0, "C"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 374
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->clear()V

    goto/16 :goto_f4

    .line 375
    :cond_3c
    const-string v0, "\u232b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 376
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->backspace()V

    goto/16 :goto_f4

    .line 377
    :cond_4b
    const-string v0, "\u00b1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 378
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->toggleSign()V

    goto/16 :goto_f4

    .line 379
    :cond_5a
    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 380
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->percent()V

    goto/16 :goto_f4

    .line 381
    :cond_69
    const-string v0, "\u00f7"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 382
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/calc/CalcEngine;->operator(C)V

    goto/16 :goto_f4

    .line 383
    :cond_7a
    const-string v0, "\u00d7"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 384
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    const/16 v0, 0x2a

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/calc/CalcEngine;->operator(C)V

    goto :goto_f4

    .line 385
    :cond_8a
    const-string v0, "\u2212"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 386
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/calc/CalcEngine;->operator(C)V

    goto :goto_f4

    .line 387
    :cond_9a
    const-string v0, "+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 388
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    const/16 v0, 0x2b

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/calc/CalcEngine;->operator(C)V

    goto :goto_f4

    .line 389
    :cond_aa
    const-string v0, "="

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f4

    .line 390
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->equalsOp()Ljava/lang/String;

    move-result-object p1

    .line 391
    if-eqz p1, :cond_f4

    .line 392
    new-instance v0, Lde/telekom/epub/ui/calc/CalcStore$Entry;

    invoke-direct {v0}, Lde/telekom/epub/ui/calc/CalcStore$Entry;-><init>()V

    .line 393
    iput-object p1, v0, Lde/telekom/epub/ui/calc/CalcStore$Entry;->expr:Ljava/lang/String;

    .line 394
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->displayText()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lde/telekom/epub/ui/calc/CalcStore$Entry;->result:Ljava/lang/String;

    .line 395
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lde/telekom/epub/ui/calc/CalcStore$Entry;->time:J

    .line 396
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->nextIndex(Landroid/content/Context;)I

    move-result p1

    iput p1, v0, Lde/telekom/epub/ui/calc/CalcStore$Entry;->index:I

    .line 397
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {p1, v1, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 398
    :goto_da
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0xc8

    if-le p1, v0, :cond_ef

    .line 399
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_da

    .line 401
    :cond_ef
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcStore;->saveHistory(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 404
    :cond_f4
    :goto_f4
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateDisplay()V

    .line 405
    return-void
.end method

.method private handleMemory(Ljava/lang/String;)V
    .registers 4

    .line 408
    const-string v0, "mc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 409
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->memoryClear()V

    goto :goto_37

    .line 410
    :cond_e
    const-string v0, "mr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->memoryRecall()V

    goto :goto_37

    .line 412
    :cond_1c
    const-string v0, "m-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 413
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->memorySub()V

    goto :goto_37

    .line 414
    :cond_2a
    const-string v0, "m+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 415
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->memoryAdd()V

    .line 417
    :cond_37
    :goto_37
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->memory()Ljava/math/BigDecimal;

    move-result-object v0

    invoke-static {p0, v0}, Lde/telekom/epub/ui/calc/CalcStore;->saveMemory(Landroid/content/Context;Ljava/math/BigDecimal;)V

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "memory "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->memory()Ljava/math/BigDecimal;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_CALC"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateDisplay()V

    .line 420
    return-void
.end method

.method private openHistoryEntry(Lde/telekom/epub/ui/calc/CalcStore$Entry;)V
    .registers 5

    .line 552
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    iget-object v1, p1, Lde/telekom/epub/ui/calc/CalcStore$Entry;->expr:Ljava/lang/String;

    iget-object v2, p1, Lde/telekom/epub/ui/calc/CalcStore$Entry;->result:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/calc/CalcEngine;->loadHistoryResult(Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/calc/CalcActivity;->setMode(Z)V

    .line 554
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "history load #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lde/telekom/epub/ui/calc/CalcStore$Entry;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lde/telekom/epub/ui/calc/CalcStore$Entry;->expr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lde/telekom/epub/ui/calc/CalcStore$Entry;->result:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_CALC"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    return-void
.end method

.method private pageCount()I
    .registers 3

    .line 483
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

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

.method private registerStatus()V
    .registers 4

    .line 273
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 274
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/calc/CalcActivity$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/calc/CalcActivity$9;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 281
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 282
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 283
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 284
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 285
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 286
    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/calc/CalcActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 289
    goto :goto_44

    .line 287
    :catchall_2b
    move-exception v0

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CALC"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    :goto_44
    return-void
.end method

.method private renderHistory()V
    .registers 17

    .line 487
    move-object/from16 v0, p0

    iget-object v1, v0, Lde/telekom/epub/ui/calc/CalcActivity;->historyList:Landroid/widget/LinearLayout;

    if-nez v1, :cond_7

    return-void

    .line 488
    :cond_7
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/calc/CalcActivity;->pageCount()I

    move-result v1

    .line 489
    iget v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    if-lt v2, v1, :cond_13

    add-int/lit8 v2, v1, -0x1

    iput v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    .line 490
    :cond_13
    iget v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    const/4 v3, 0x0

    if-gez v2, :cond_1a

    iput v3, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    .line 491
    :cond_1a
    iget-object v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 492
    iget-object v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    if-eqz v2, :cond_5d

    .line 493
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 494
    const-string v6, "No history yet."

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 495
    const/4 v6, 0x2

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v2, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 496
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 497
    const v6, -0xbbbbbc

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 498
    const/16 v6, 0x11

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 499
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 500
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 502
    iget-object v4, v0, Lde/telekom/epub/ui/calc/CalcActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    goto/16 :goto_123

    .line 504
    :cond_5d
    iget v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    const/4 v6, 0x5

    mul-int/lit8 v2, v2, 0x5

    .line 505
    iget-object v7, v0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v8, v2, 0x5

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 506
    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v8

    .line 507
    const-string v9, "calc_history_card"

    const-string v10, "layout"

    invoke-static {v0, v9, v10}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    .line 508
    const/4 v10, 0x0

    :goto_7b
    if-ge v10, v6, :cond_123

    .line 509
    add-int v11, v2, v10

    .line 510
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 512
    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v0, v13}, Lde/telekom/epub/ui/calc/CalcUi;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 513
    if-ge v11, v7, :cond_10e

    if-eqz v9, :cond_10e

    .line 514
    iget-object v13, v0, Lde/telekom/epub/ui/calc/CalcActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v9, v13, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v13

    .line 515
    invoke-virtual {v13, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    iget-object v12, v0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lde/telekom/epub/ui/calc/CalcStore$Entry;

    .line 517
    nop

    .line 518
    const-string v12, "calc_card_expr"

    invoke-static {v0, v12}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v12

    .line 517
    invoke-virtual {v13, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    .line 519
    nop

    .line 520
    const-string v14, "calc_card_result"

    invoke-static {v0, v14}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v14

    .line 519
    invoke-virtual {v13, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    .line 521
    nop

    .line 522
    const-string v15, "calc_card_meta"

    invoke-static {v0, v15}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v15

    .line 521
    invoke-virtual {v13, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    .line 523
    if-eqz v12, :cond_cf

    iget-object v3, v11, Lde/telekom/epub/ui/calc/CalcStore$Entry;->expr:Ljava/lang/String;

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 524
    :cond_cf
    if-eqz v14, :cond_d6

    iget-object v3, v11, Lde/telekom/epub/ui/calc/CalcStore$Entry;->result:Ljava/lang/String;

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 525
    :cond_d6
    if-eqz v15, :cond_100

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "#"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v12, v11, Lde/telekom/epub/ui/calc/CalcStore$Entry;->index:I

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, "  "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v11, Lde/telekom/epub/ui/calc/CalcStore$Entry;->time:J

    invoke-static {v4, v5}, Lde/telekom/epub/ui/calc/CalcActivity;->stamp(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 526
    :cond_100
    new-instance v3, Lde/telekom/epub/ui/calc/CalcActivity$12;

    invoke-direct {v3, v0, v11}, Lde/telekom/epub/ui/calc/CalcActivity$12;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;Lde/telekom/epub/ui/calc/CalcStore$Entry;)V

    invoke-static {v13, v3}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 532
    iget-object v3, v0, Lde/telekom/epub/ui/calc/CalcActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 533
    goto :goto_11b

    .line 534
    :cond_10e
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 535
    invoke-virtual {v3, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    iget-object v4, v0, Lde/telekom/epub/ui/calc/CalcActivity;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 508
    :goto_11b
    add-int/lit8 v10, v10, 0x1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    goto/16 :goto_7b

    .line 540
    :cond_123
    :goto_123
    iget-object v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->pageLabel:Landroid/widget/TextView;

    const/4 v3, 0x1

    if-eqz v2, :cond_14b

    .line 541
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Page "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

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

    .line 543
    :cond_14b
    iget-object v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->prevButton:Landroid/view/View;

    if-eqz v2, :cond_159

    iget v4, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    if-lez v4, :cond_155

    const/4 v4, 0x1

    goto :goto_156

    :cond_155
    const/4 v4, 0x0

    :goto_156
    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 544
    :cond_159
    iget-object v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->nextButton:Landroid/view/View;

    if-eqz v2, :cond_168

    iget v4, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I

    sub-int/2addr v1, v3

    if-ge v4, v1, :cond_164

    const/4 v1, 0x1

    goto :goto_165

    :cond_164
    const/4 v1, 0x0

    :goto_165
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 545
    :cond_168
    iget-object v1, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histCount:Landroid/widget/TextView;

    if-eqz v1, :cond_194

    .line 546
    iget-object v1, v0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 547
    iget-object v2, v0, Lde/telekom/epub/ui/calc/CalcActivity;->histCount:Landroid/widget/TextView;

    if-nez v1, :cond_179

    const-string v1, "0 ENTRIES"

    goto :goto_191

    :cond_179
    if-ne v1, v3, :cond_17e

    const-string v1, "1 ENTRY"

    goto :goto_191

    :cond_17e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ENTRIES"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_191
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 549
    :cond_194
    return-void
.end method

.method private setHeaderIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 338
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 339
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 340
    :cond_b
    return-void
.end method

.method private setMode(Z)V
    .registers 5

    .line 437
    iput-boolean p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    .line 438
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z

    .line 439
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateClearButton()V

    .line 440
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->calcPage:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_19

    iget-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    if-eqz v2, :cond_15

    const/16 v2, 0x8

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 441
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyPage:Landroid/view/View;

    if-eqz v0, :cond_28

    iget-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    if-eqz v2, :cond_23

    const/4 v2, 0x0

    goto :goto_25

    :cond_23
    const/16 v2, 0x8

    :goto_25
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 442
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->displayBox:Landroid/view/View;

    if-eqz v0, :cond_37

    iget-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    if-eqz v2, :cond_33

    const/16 v2, 0x8

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    :goto_34
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 443
    :cond_37
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->memoryRow:Landroid/view/View;

    if-eqz v0, :cond_44

    iget-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    if-eqz v2, :cond_41

    const/16 p1, 0x8

    :cond_41
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 444
    :cond_44
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->applyTabStyles()V

    .line 445
    iget-boolean p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z

    const-string v0, "TOLINO_CALC"

    if-eqz p1, :cond_56

    .line 446
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->renderHistory()V

    .line 447
    const-string p1, "mode history"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5e

    .line 449
    :cond_56
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateDisplay()V

    .line 450
    const-string p1, "mode calc"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    :goto_5e
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_6a

    .line 453
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 454
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->rootView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 456
    :cond_6a
    return-void
.end method

.method private static stamp(J)Ljava/lang/String;
    .registers 6

    .line 558
    const-wide/16 v0, 0x0

    const-string v2, ""

    cmp-long v3, p0, v0

    if-gtz v3, :cond_9

    return-object v2

    .line 560
    :cond_9
    :try_start_9
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_1c

    return-object p0

    .line 561
    :catchall_1c
    move-exception p0

    .line 562
    return-object v2
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 317
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 318
    :cond_5
    const-string v0, "head_battery_full"

    .line 320
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/calc/CalcActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 321
    if-eqz v1, :cond_53

    .line 322
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 323
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 324
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 325
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 326
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 327
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 328
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 329
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 330
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 331
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 333
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 334
    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/calc/CalcActivity;->setHeaderIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 335
    return-void
.end method

.method private updateClearButton()V
    .registers 4

    .line 466
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearButton:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 467
    :cond_5
    iget-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z

    if-eqz v1, :cond_2b

    .line 468
    const-string v1, "CONFIRM"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    iget v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearConfirmBg:I

    if-eqz v0, :cond_17

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearButton:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 470
    :cond_17
    iget v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearConfirmText:I

    if-eqz v0, :cond_4c

    .line 471
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearButton:Landroid/widget/TextView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearConfirmText:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_4c

    .line 474
    :cond_2b
    const-string v1, "CLEAR"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
    iget v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearBg:I

    if-eqz v0, :cond_39

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearButton:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 476
    :cond_39
    iget v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearText:I

    if-eqz v0, :cond_4c

    .line 477
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearButton:Landroid/widget/TextView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearText:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 480
    :cond_4c
    :goto_4c
    return-void
.end method

.method private updateDisplay()V
    .registers 6

    .line 423
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->exprView:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/calc/CalcEngine;->expressionText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->resultView:Landroid/widget/TextView;

    if-eqz v0, :cond_1a

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/calc/CalcEngine;->displayText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->hasMemory()Z

    move-result v0

    .line 426
    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->memBadge:Landroid/widget/TextView;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_30

    if-eqz v0, :cond_2b

    const/4 v4, 0x0

    goto :goto_2d

    :cond_2b
    const/16 v4, 0x8

    :goto_2d
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 427
    :cond_30
    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->memTag:Landroid/widget/TextView;

    if-eqz v1, :cond_3c

    if-eqz v0, :cond_37

    goto :goto_39

    :cond_37
    const/16 v2, 0x8

    :goto_39
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 428
    :cond_3c
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->fitReadout()V

    .line 429
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 293
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateWifiIcon()V

    .line 294
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateBatteryIcon()V

    .line 295
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 299
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 301
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/calc/CalcActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 302
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 303
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 304
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 305
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 306
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 307
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 308
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 309
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 312
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 313
    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/calc/CalcActivity;->setHeaderIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 314
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    .line 69
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 70
    const-string p1, "activity_calc"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 71
    const-string v0, "TOLINO_CALC"

    if-nez p1, :cond_18

    .line 72
    const-string p1, "activity_calc layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->finish()V

    .line 74
    return-void

    .line 76
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->setContentView(I)V

    .line 78
    const-string p1, "calc_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->rootView:Landroid/view/View;

    .line 79
    const-string p1, "calc_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->calcPage:Landroid/view/View;

    .line 80
    const-string p1, "calc_history_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyPage:Landroid/view/View;

    .line 81
    const-string p1, "calc_tab_calc"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->tabCalc:Landroid/widget/TextView;

    .line 82
    const-string p1, "calc_tab_history"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->tabHistory:Landroid/widget/TextView;

    .line 83
    const-string p1, "calc_expr"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->exprView:Landroid/widget/TextView;

    .line 84
    const-string p1, "calc_result"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->resultView:Landroid/widget/TextView;

    .line 85
    const-string p1, "calc_display"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->displayBox:Landroid/view/View;

    .line 86
    const-string p1, "calc_mem_row"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->memoryRow:Landroid/view/View;

    .line 87
    const-string p1, "calc_mem_tag"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->memTag:Landroid/widget/TextView;

    .line 88
    const-string p1, "calc_mem_badge"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->memBadge:Landroid/widget/TextView;

    .line 89
    const-string p1, "calc_history_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->historyList:Landroid/widget/LinearLayout;

    .line 90
    const-string p1, "calc_page_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->pageLabel:Landroid/widget/TextView;

    .line 91
    const-string p1, "calc_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->prevButton:Landroid/view/View;

    .line 92
    const-string p1, "calc_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->nextButton:Landroid/view/View;

    .line 93
    const-string p1, "calc_clear"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearButton:Landroid/widget/TextView;

    .line 94
    const-string p1, "calc_hist_count"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->histCount:Landroid/widget/TextView;

    .line 95
    const-string p1, "calc_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 96
    const-string p1, "calc_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 98
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->resultView:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_12b

    .line 99
    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v3, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 100
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->resultView:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 102
    :cond_12b
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->exprView:Landroid/widget/TextView;

    if-eqz p1, :cond_134

    .line 103
    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 105
    :cond_134
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->rootView:Landroid/view/View;

    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcUi;->applyCrispText(Landroid/view/View;)V

    .line 106
    const-string p1, "calc_clear_confirm_bg"

    const-string v3, "drawable"

    invoke-static {p0, p1, v3}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearConfirmBg:I

    .line 107
    const-string p1, "calc_clear_confirm_text"

    const-string v4, "color"

    invoke-static {p0, p1, v4}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearConfirmText:I

    .line 108
    const-string p1, "calc_clear_bg"

    invoke-static {p0, p1, v3}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearBg:I

    .line 109
    const-string p1, "calc_key_text"

    invoke-static {p0, p1, v4}, Lde/telekom/epub/ui/calc/CalcUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearText:I

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->loadMemory(Landroid/content/Context;)Ljava/math/BigDecimal;

    move-result-object v3

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/calc/CalcEngine;->setMemory(Ljava/math/BigDecimal;)V

    .line 112
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->loadHistory(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 113
    :goto_16f
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v3, 0xc8

    if-le p1, v3, :cond_184

    .line 114
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_16f

    .line 117
    :cond_184
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->displayBox:Landroid/view/View;

    if-eqz p1, :cond_190

    .line 118
    new-instance v3, Lde/telekom/epub/ui/calc/CalcActivity$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/calc/CalcActivity$1;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 127
    :cond_190
    const-string p1, "calc_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 128
    new-instance v3, Lde/telekom/epub/ui/calc/CalcActivity$2;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/calc/CalcActivity$2;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-static {p1, v3}, Lde/telekom/epub/ui/calc/CalcUi;->bindIcon(Landroid/widget/ImageView;Ljava/lang/Runnable;)V

    .line 134
    const-string p1, "calc_refresh"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 135
    new-instance v3, Lde/telekom/epub/ui/calc/CalcActivity$3;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/calc/CalcActivity$3;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-static {p1, v3}, Lde/telekom/epub/ui/calc/CalcUi;->bindIcon(Landroid/widget/ImageView;Ljava/lang/Runnable;)V

    .line 143
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->tabCalc:Landroid/widget/TextView;

    new-instance v3, Lde/telekom/epub/ui/calc/CalcActivity$4;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/calc/CalcActivity$4;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-static {p1, v3}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 149
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->tabHistory:Landroid/widget/TextView;

    new-instance v3, Lde/telekom/epub/ui/calc/CalcActivity$5;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/calc/CalcActivity$5;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-static {p1, v3}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 156
    const-string p1, "calc_key_c"

    const-string v3, "C"

    invoke-direct {p0, p1, v3}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    const-string p1, "calc_key_del"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/calc/CalcUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/calc/CalcActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 158
    if-eqz v3, :cond_218

    .line 160
    :try_start_1e1
    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "fonts/calc_backspace.ttf"

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 161
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 162
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V
    :try_end_1fc
    .catchall {:try_start_1e1 .. :try_end_1fc} :catchall_1fd

    .line 165
    goto :goto_218

    .line 163
    :catchall_1fd
    move-exception v2

    .line 164
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "backspace font missing: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    :cond_218
    :goto_218
    const-string v2, "\u232b"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const-string p1, "calc_key_pct"

    const-string v2, "%"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string p1, "calc_key_div"

    const-string v2, "\u00f7"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string p1, "calc_key_7"

    const-string v2, "7"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    const-string p1, "calc_key_8"

    const-string v2, "8"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    const-string p1, "calc_key_9"

    const-string v2, "9"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    const-string p1, "calc_key_mul"

    const-string v2, "\u00d7"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    const-string p1, "calc_key_4"

    const-string v2, "4"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string p1, "calc_key_5"

    const-string v2, "5"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string p1, "calc_key_6"

    const-string v2, "6"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string p1, "calc_key_sub"

    const-string v2, "\u2212"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    const-string p1, "calc_key_1"

    const-string v2, "1"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string p1, "calc_key_2"

    const-string v2, "2"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const-string p1, "calc_key_3"

    const-string v2, "3"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string p1, "calc_key_add"

    const-string v2, "+"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const-string p1, "calc_key_sign"

    const-string v2, "\u00b1"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    const-string p1, "calc_key_0"

    const-string v2, "0"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    const-string p1, "calc_key_dot"

    const-string v2, "."

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    const-string p1, "calc_key_eq"

    const-string v2, "="

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    const-string p1, "calc_mc"

    const-string v2, "mc"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindMem(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    const-string p1, "calc_mr"

    const-string v2, "mr"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindMem(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    const-string p1, "calc_mminus"

    const-string v2, "m-"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindMem(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    const-string p1, "calc_mplus"

    const-string v2, "m+"

    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->bindMem(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->clearButton:Landroid/widget/TextView;

    new-instance v2, Lde/telekom/epub/ui/calc/CalcActivity$6;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/calc/CalcActivity$6;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-static {p1, v2}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 211
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->prevButton:Landroid/view/View;

    new-instance v2, Lde/telekom/epub/ui/calc/CalcActivity$7;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/calc/CalcActivity$7;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-static {p1, v2}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 222
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->nextButton:Landroid/view/View;

    new-instance v2, Lde/telekom/epub/ui/calc/CalcActivity$8;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/calc/CalcActivity$8;-><init>(Lde/telekom/epub/ui/calc/CalcActivity;)V

    invoke-static {p1, v2}, Lde/telekom/epub/ui/calc/CalcUi;->bind(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 236
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateClearButton()V

    .line 237
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/calc/CalcActivity;->setMode(Z)V

    .line 238
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "open memory="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v1}, Lde/telekom/epub/ui/calc/CalcEngine;->memory()Ljava/math/BigDecimal;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " history="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    .line 239
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 238
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 252
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->engine:Lde/telekom/epub/ui/calc/CalcEngine;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->memory()Ljava/math/BigDecimal;

    move-result-object v0

    invoke-static {p0, v0}, Lde/telekom/epub/ui/calc/CalcStore;->saveMemory(Landroid/content/Context;Ljava/math/BigDecimal;)V

    .line 254
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;

    invoke-static {p0, v0}, Lde/telekom/epub/ui/calc/CalcStore;->saveHistory(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1e

    .line 257
    :try_start_15
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/calc/CalcActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1a

    .line 258
    :catchall_19
    move-exception v0

    :goto_1a
    nop

    .line 259
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 261
    :cond_1e
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 244
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 245
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->applyLightButton()V

    .line 246
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->registerStatus()V

    .line 247
    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcActivity;->updateStatusIcons()V

    .line 248
    return-void
.end method
