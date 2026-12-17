.class public Lcom/hughes/android/dictionary/DictionaryActivity;
.super Landroid/app/ListActivity;
.source "DictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;,
        Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;,
        Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;,
        Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;
    }
.end annotation


# static fields
.field static final CHAR_DASH:Ljava/util/regex/Pattern;

.field static final LOG:Ljava/lang/String; = "QuickDic"

.field static WEIGHT_0:Landroid/view/ViewGroup$LayoutParams;

.field static WEIGHT_1:Landroid/view/ViewGroup$LayoutParams;

.field static final WHITESPACE:Ljava/util/regex/Pattern;


# instance fields
.field application:Lcom/hughes/android/dictionary/DictionaryApplication;

.field private final clickOpensContextMenu:Z

.field private currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

.field private cursorDelayMillis:J

.field dictFile:Ljava/io/File;

.field dictRaf:Ljava/io/RandomAccessFile;

.field dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

.field fontSizeSp:I

.field index:Lcom/hughes/android/dictionary/engine/Index;

.field indexAdapter:Landroid/widget/ListAdapter;

.field indexIndex:I

.field private volatile indexPrepFinished:Z

.field langButton:Landroid/widget/Button;

.field final random:Ljava/util/Random;

.field rowsToShow:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation
.end field

.field private final saveOnlyFirstSubentry:Z

.field private final searchExecutor:Ljava/util/concurrent/Executor;

.field searchText:Landroid/widget/EditText;

.field final searchTextWatcher:Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;

.field selectedSpannableIndex:I

.field selectedSpannableText:Ljava/lang/String;

.field textColorFg:I

.field final textViewLongClickListenerIndex0:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

.field final textViewLongClickListenerIndex1:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

.field volatile ttsReady:Z

.field typeface:Landroid/graphics/Typeface;

.field final uiHandler:Landroid/os/Handler;

.field private final wordList:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-string v0, "\\s+"

    .line 522
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hughes/android/dictionary/DictionaryActivity;->WHITESPACE:Ljava/util/regex/Pattern;

    .line 524
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    sput-object v0, Lcom/hughes/android/dictionary/DictionaryActivity;->WEIGHT_1:Landroid/view/ViewGroup$LayoutParams;

    .line 532
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    sput-object v0, Lcom/hughes/android/dictionary/DictionaryActivity;->WEIGHT_0:Landroid/view/ViewGroup$LayoutParams;

    const-string v0, "[\'\\p{L}\\p{M}\\p{N}]+"

    .line 536
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hughes/android/dictionary/DictionaryActivity;->CHAR_DASH:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 547
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    const/4 v0, 0x0

    .line 478
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictFile:Ljava/io/File;

    .line 479
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    .line 480
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    const/4 v1, 0x0

    .line 481
    iput v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    .line 482
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 483
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->rowsToShow:Ljava/util/List;

    .line 486
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->uiHandler:Landroid/os/Handler;

    const/high16 v2, -0x1000000

    .line 488
    iput v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->textColorFg:I

    .line 489
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$1;

    invoke-direct {v2, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$1;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    .line 490
    invoke-static {v2}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iput-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchExecutor:Ljava/util/concurrent/Executor;

    .line 499
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    .line 505
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->wordList:Ljava/io/File;

    .line 506
    iput-boolean v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->saveOnlyFirstSubentry:Z

    .line 507
    iput-boolean v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->clickOpensContextMenu:Z

    .line 509
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexAdapter:Landroid/widget/ListAdapter;

    .line 510
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;

    invoke-direct {v2, p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/DictionaryActivity$1;)V

    iput-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchTextWatcher:Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;

    .line 516
    iput-boolean v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexPrepFinished:Z

    .line 518
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    iput-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->random:Ljava/util/Random;

    const-wide/16 v2, 0x64

    .line 520
    iput-wide v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->cursorDelayMillis:J

    .line 538
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableText:Ljava/lang/String;

    const/4 v2, -0x1

    .line 540
    iput v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableIndex:I

    .line 542
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    invoke-direct {v2, p0, v1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;ILcom/hughes/android/dictionary/DictionaryActivity$1;)V

    iput-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->textViewLongClickListenerIndex0:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    .line 544
    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2, v0}, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;ILcom/hughes/android/dictionary/DictionaryActivity$1;)V

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->textViewLongClickListenerIndex1:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/hughes/android/dictionary/DictionaryActivity;Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V
    .locals 0

    .line 99
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/DictionaryActivity;->createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->searchFinished(Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V

    return-void
.end method

.method static synthetic access$400(Lcom/hughes/android/dictionary/DictionaryActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->moveCursorToRight()V

    return-void
.end method

.method static synthetic access$502(Lcom/hughes/android/dictionary/DictionaryActivity;Z)Z
    .locals 0

    .line 99
    iput-boolean p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexPrepFinished:Z

    return p1
.end method

.method static synthetic access$600(Lcom/hughes/android/dictionary/DictionaryActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->onClearSearchTextButton()V

    return-void
.end method

.method static synthetic access$700(Lcom/hughes/android/dictionary/DictionaryActivity;Ljava/lang/String;I)V
    .locals 0

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/hughes/android/dictionary/DictionaryActivity;->jumpToTextFromHyperLink(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$800(Lcom/hughes/android/dictionary/DictionaryActivity;)Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hughes/android/dictionary/DictionaryActivity;I)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->jumpToRow(I)V

    return-void
.end method

.method private changeIndexAndResearch(I)V
    .locals 2

    .line 552
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Changing index to: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuickDic"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const-string p1, "Invalid index."

    .line 554
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 557
    :cond_0
    iput p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    .line 558
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/Index;

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 559
    new-instance p1, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {p1, p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index;)V

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexAdapter:Landroid/widget/ListAdapter;

    .line 560
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "changingIndex, newLang="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->longName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictFile:Ljava/io/File;

    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setDictionaryPrefs(Landroid/content/Context;Ljava/io/File;ILjava/lang/String;)V

    .line 562
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexAdapter:Landroid/widget/ListAdapter;

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 563
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->updateLangButton()V

    .line 564
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->setSearchText(Ljava/lang/String;Z)V

    return-void
.end method

.method private createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V
    .locals 3

    .line 583
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 584
    sget-object p1, Lcom/hughes/android/dictionary/DictionaryActivity;->CHAR_DASH:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 585
    :goto_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 586
    new-instance p3, Lcom/hughes/android/util/NonLinkClickableSpan;

    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->textColorFg:I

    invoke-direct {p3, v0}, Lcom/hughes/android/util/NonLinkClickableSpan;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->start()I

    move-result v0

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    const/16 v2, 0x11

    invoke-interface {p2, p3, v0, v1, v2}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static getLaunchIntent(Ljava/io/File;ILjava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 459
    const-class v0, Lcom/hughes/android/dictionary/DictionaryActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 460
    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 461
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v0, "dictFile"

    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "indexIndex"

    .line 462
    invoke-virtual {v1, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p0, "searchToken"

    .line 463
    invoke-virtual {v1, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v1
.end method

.method private final jumpToRow(I)V
    .locals 3

    .line 617
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    .line 618
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "jumpToRow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", refocusSearchText="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "QuickDic"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->requestFocusFromTouch()Z

    .line 620
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 621
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setSelected(Z)V

    if-eqz v0, :cond_0

    .line 623
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private jumpToTextFromHyperLink(Ljava/lang/String;I)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 631
    :goto_0
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, -0x1

    if-ge v1, v2, :cond_2

    .line 632
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/Index;

    .line 633
    iget-boolean v4, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexPrepFinished:Z

    if-eqz v4, :cond_0

    .line 634
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Doing index lookup: on "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 635
    invoke-virtual {v2, p1}, Lcom/hughes/android/dictionary/engine/Index;->findExact(Ljava/lang/String;)Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 637
    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    iget v4, v4, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/RowBase;

    invoke-virtual {v2, v0}, Lcom/hughes/android/dictionary/engine/RowBase;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 638
    iget-boolean v2, v2, Lcom/hughes/android/dictionary/engine/TokenRow;->hasMainEntry:Z

    if-eqz v2, :cond_1

    goto :goto_1

    .line 644
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipping findExact on index "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "QuickDic"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    :goto_1
    if-ne v1, v3, :cond_3

    goto :goto_2

    :cond_3
    move p2, v1

    .line 650
    :goto_2
    iget v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    const/4 v2, 0x1

    if-eq v1, p2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_5

    .line 652
    invoke-direct {p0, p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->setSearchText(Ljava/lang/String;Z)V

    .line 653
    invoke-direct {p0, p2}, Lcom/hughes/android/dictionary/DictionaryActivity;->changeIndexAndResearch(I)V

    goto :goto_4

    .line 655
    :cond_5
    invoke-direct {p0, p1, v2}, Lcom/hughes/android/dictionary/DictionaryActivity;->setSearchText(Ljava/lang/String;Z)V

    :goto_4
    return-void
.end method

.method private moveCursorToRight()V
    .locals 6

    .line 661
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getLayout()Landroid/text/Layout;

    move-result-object v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x64

    .line 662
    iput-wide v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->cursorDelayMillis:J

    .line 664
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getLayout()Landroid/text/Layout;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/Selection;->moveToRightEdge(Landroid/text/Spannable;Landroid/text/Layout;)Z

    goto :goto_0

    .line 666
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->uiHandler:Landroid/os/Handler;

    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$2;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$2;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    iget-wide v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->cursorDelayMillis:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v0, 0x2710

    const-wide/16 v2, 0x2

    .line 673
    iget-wide v4, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->cursorDelayMillis:J

    mul-long v4, v4, v2

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->cursorDelayMillis:J

    :goto_0
    return-void
.end method

.method private onClearSearchTextButton()V
    .locals 2

    const-string v0, ""

    const/4 v1, 0x1

    .line 713
    invoke-direct {p0, v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setSearchText(Ljava/lang/String;Z)V

    .line 714
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->showKeyboard()V

    return-void
.end method

.method private searchFinished(Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V
    .locals 5

    .line 1239
    iget-object v0, p1, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "QuickDic"

    if-eqz v0, :cond_0

    .line 1240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Search operation was interrupted: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1243
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    if-eq p1, v0, :cond_1

    .line 1244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stale searchOperation finished: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1248
    :cond_1
    iget-object v0, p1, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->searchResult:Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    .line 1249
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "searchFinished: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", searchResult="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 1251
    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    .line 1252
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->uiHandler:Landroid/os/Handler;

    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$17;

    invoke-direct {v2, p0, v0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$17;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index$IndexEntry;Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V

    const-wide/16 v3, 0x14

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static setDictionaryPrefs(Landroid/content/Context;Ljava/io/File;ILjava/lang/String;)V
    .locals 0

    .line 470
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 471
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string p3, "dictFile"

    invoke-interface {p0, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p1, "indexIndex"

    .line 472
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string p1, "searchToken"

    const-string p2, ""

    .line 473
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 474
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private setSearchText(Ljava/lang/String;Z)V
    .locals 1

    if-nez p2, :cond_0

    .line 1290
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    .line 1292
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1293
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1294
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->moveCursorToRight()V

    if-eqz p2, :cond_1

    .line 1296
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->onSearchTextChange(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private showKeyboard()V
    .locals 4

    .line 1306
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$18;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$18;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method clearFiltered()V
    .locals 2

    .line 573
    sget v0, Lcom/hughes/android/dictionary/R$id;->UpButton:I

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 574
    sget v0, Lcom/hughes/android/dictionary/R$id;->DownButton:I

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 575
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v0, p0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index;)V

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    const/4 v0, 0x0

    .line 576
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->rowsToShow:Ljava/util/List;

    return-void
.end method

.method defocusSearchText()V
    .locals 1

    .line 603
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    return-void
.end method

.method isFiltered()Z
    .locals 1

    .line 612
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->rowsToShow:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 680
    invoke-super {p0, p1, p2, p3}, Landroid/app/ListActivity;->onActivityResult(IILandroid/content/Intent;)V

    if-eqz p3, :cond_0

    const-string p1, "searchToken"

    .line 681
    invoke-virtual {p3, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 682
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onActivityResult: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "QuickDic"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    invoke-direct {p0, p1, p2}, Lcom/hughes/android/dictionary/DictionaryActivity;->jumpToTextFromHyperLink(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method onAppendToWordList(Lcom/hughes/android/dictionary/engine/RowBase;)V
    .locals 6

    .line 689
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->defocusSearchText()V

    .line 691
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 692
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v2, "yyyy.MM.dd HH:mm:ss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 693
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/Index;->longName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    .line 694
    invoke-virtual {p1, v2}, Lcom/hughes/android/dictionary/engine/RowBase;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v3

    invoke-virtual {v3}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 695
    invoke-virtual {p1, v1}, Lcom/hughes/android/dictionary/engine/RowBase;->getRawText(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 696
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Writing : "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "QuickDic"

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    :try_start_0
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->wordList:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 700
    new-instance p1, Ljava/io/PrintWriter;

    new-instance v4, Ljava/io/FileWriter;

    iget-object v5, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->wordList:Ljava/io/File;

    invoke-direct {v4, v5, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {p1, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 701
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 702
    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 704
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to append to "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->wordList:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 705
    sget p1, Lcom/hughes/android/dictionary/R$string;->failedAddingToWordList:I

    new-array v0, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->wordList:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    invoke-virtual {p0, p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 706
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method onCopy(Lcom/hughes/android/dictionary/engine/RowBase;)V
    .locals 3

    .line 720
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->defocusSearchText()V

    .line 722
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Copy, row="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuickDic"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 724
    invoke-virtual {p1, v2}, Lcom/hughes/android/dictionary/engine/RowBase;->getRawText(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "clipboard"

    .line 725
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/text/ClipboardManager;

    .line 726
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    .line 727
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Copied: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8

    const-string v0, ""

    .line 733
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "QuickDic"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 734
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 736
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/DictionaryApplication;

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    .line 737
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 738
    new-instance v3, Ljava/io/File;

    const-string v4, "dictFile"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictFile:Ljava/io/File;

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 741
    :try_start_0
    iget-object v6, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Lcom/hughes/android/dictionary/DictionaryApplication;->getDictionaryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 742
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "QuickDic: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/hughes/android/dictionary/DictionaryActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 743
    new-instance v3, Ljava/io/RandomAccessFile;

    iget-object v6, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictFile:Ljava/io/File;

    const-string v7, "r"

    invoke-direct {v3, v6, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    .line 744
    new-instance v6, Lcom/hughes/android/dictionary/engine/Dictionary;

    invoke-direct {v6, v3}, Lcom/hughes/android/dictionary/engine/Dictionary;-><init>(Ljava/io/RandomAccessFile;)V

    iput-object v6, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "indexIndex"

    .line 760
    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    if-eqz p1, :cond_0

    .line 762
    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    .line 764
    :cond_0
    iget v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v3, v3, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v1, v3

    iput v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    .line 765
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Loading index "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    iget v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/Index;

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 767
    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v1, p0, v3}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index;)V

    invoke-virtual {p0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 770
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/hughes/android/dictionary/DictionaryActivity$3;

    invoke-direct {v3, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$3;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 804
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 806
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->typeface:Landroid/graphics/Typeface;

    if-nez v1, :cond_1

    const-string v1, "Unable to create typeface, using default."

    .line 808
    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->typeface:Landroid/graphics/Typeface;

    :cond_1
    const/16 v1, 0xe

    .line 811
    iput v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->fontSizeSp:I

    .line 812
    sget v1, Lcom/hughes/android/dictionary/R$layout;->dictionary_activity:I

    invoke-virtual {p0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setContentView(I)V

    .line 813
    sget v1, Lcom/hughes/android/dictionary/R$id;->SearchText:I

    invoke-virtual {p0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    .line 814
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 815
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchTextWatcher:Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 816
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    new-instance v3, Lcom/hughes/android/dictionary/DictionaryActivity$4;

    invoke-direct {v3, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$4;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 825
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "searchToken"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_2

    .line 827
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_2
    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    move-object v0, v1

    .line 832
    :goto_0
    invoke-direct {p0, v0, v5}, Lcom/hughes/android/dictionary/DictionaryActivity;->setSearchText(Ljava/lang/String;Z)V

    .line 833
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Trying to restore searchText="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    sget p1, Lcom/hughes/android/dictionary/R$id;->ClearSearchTextButton:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 836
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$5;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$5;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 843
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string/jumbo v1, "showClearSearchTextButton"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 846
    sget p1, Lcom/hughes/android/dictionary/R$id;->LangButton:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->langButton:Landroid/widget/Button;

    .line 847
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$6;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$6;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 854
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->langButton:Landroid/widget/Button;

    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$7;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$7;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 862
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->updateLangButton()V

    .line 864
    sget p1, Lcom/hughes/android/dictionary/R$id;->UpButton:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 865
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$8;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$8;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 872
    sget v0, Lcom/hughes/android/dictionary/R$id;->DownButton:I

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 873
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$9;

    invoke-direct {v2, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$9;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 880
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string/jumbo v3, "showPreviousNextButtons"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x0

    goto :goto_2

    :cond_5
    const/16 v2, 0x8

    :goto_2
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 882
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    const/16 v4, 0x8

    :goto_3
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 905
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->registerForContextMenu(Landroid/view/View;)V

    .line 907
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictFile:Ljava/io/File;

    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setDictionaryPrefs(Landroid/content/Context;Ljava/io/File;ILjava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    const-string v1, "Unable to load dictionary."

    .line 746
    invoke-static {v2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 747
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    if-eqz v1, :cond_7

    .line 749
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    move-exception v1

    const-string v3, "Unable to close dictRaf."

    .line 751
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4
    const/4 v1, 0x0

    .line 753
    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    .line 755
    :cond_7
    sget v1, Lcom/hughes/android/dictionary/R$string;->invalidDictionary:I

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v4

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v5

    invoke-virtual {p0, v1, v2}, Lcom/hughes/android/dictionary/DictionaryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 756
    invoke-static {}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getLaunchIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->startActivity(Landroid/content/Intent;)V

    .line 757
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->finish()V

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 4

    .line 917
    check-cast p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 918
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object p2

    iget p3, p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {p2, p3}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hughes/android/dictionary/engine/RowBase;

    .line 920
    sget p3, Lcom/hughes/android/dictionary/R$string;->addToWordList:I

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->wordList:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, p3, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Landroid/view/ContextMenu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p3

    .line 921
    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$10;

    invoke-direct {v1, p0, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$10;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/RowBase;)V

    invoke-interface {p3, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    const-string p3, "Share"

    .line 930
    invoke-interface {p1, p3}, Landroid/view/ContextMenu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p3

    .line 931
    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$11;

    invoke-direct {v1, p0, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$11;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/RowBase;)V

    invoke-interface {p3, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    const p3, 0x1040001

    .line 944
    invoke-interface {p1, p3}, Landroid/view/ContextMenu;->add(I)Landroid/view/MenuItem;

    move-result-object p3

    .line 945
    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$12;

    invoke-direct {v1, p0, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$12;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/RowBase;)V

    invoke-interface {p3, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 954
    iget-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableText:Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 956
    sget p3, Lcom/hughes/android/dictionary/R$string;->searchForSelection:I

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableText:Ljava/lang/String;

    aput-object v1, v0, v3

    invoke-virtual {p0, p3, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Landroid/view/ContextMenu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 957
    new-instance p3, Lcom/hughes/android/dictionary/DictionaryActivity$13;

    invoke-direct {p3, p0, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$13;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Ljava/lang/String;)V

    invoke-interface {p1, p3}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    :cond_0
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 1

    .line 972
    sget v0, Lcom/hughes/android/dictionary/R$string;->dictionaryManager:I

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 973
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$14;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$14;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .locals 4

    .line 989
    invoke-super {p0}, Landroid/app/ListActivity;->onDestroy()V

    .line 990
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    return-void

    .line 994
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    const/4 v1, 0x0

    .line 995
    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    const-string v2, "QuickDic"

    if-eqz v0, :cond_1

    const-string v3, "Interrupting search to shut down."

    .line 999
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1000
    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    .line 1001
    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1
    :try_start_0
    const-string v0, "Closing RAF."

    .line 1005
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1006
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v3, "Failed to close dictionary"

    .line 1008
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1010
    :goto_0
    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1016
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1017
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1018
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result p2

    int-to-char p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->setSearchText(Ljava/lang/String;Z)V

    :cond_0
    return v1

    :cond_1
    const/16 v0, 0x42

    if-ne p1, v0, :cond_2

    const-string p1, "QuickDic"

    const-string p2, "Trying to hide soft keyboard."

    .line 1029
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "input_method"

    .line 1030
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 1031
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return v1

    .line 1035
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method onLanguageButton()V
    .locals 2

    .line 1044
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1045
    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x0

    .line 1046
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    .line 1048
    :cond_0
    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Dictionary;->indices:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->changeIndexAndResearch(I)V

    return-void
.end method

.method onLanguageButtonLongClick(Landroid/content/Context;)V
    .locals 6

    .line 1053
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1054
    sget p1, Lcom/hughes/android/dictionary/R$layout;->select_dictionary_dialog:I

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(I)V

    .line 1055
    sget p1, Lcom/hughes/android/dictionary/R$string;->selectDictionary:I

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setTitle(I)V

    .line 1056
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/DictionaryApplication;

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/DictionaryApplication;->getUsableDicts()Ljava/util/List;

    move-result-object p1

    const v1, 0x102000a

    .line 1057
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 1059
    new-instance v2, Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/ListView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1060
    sget v3, Lcom/hughes/android/dictionary/R$string;->dictionaryManager:I

    invoke-virtual {p0, v3}, Lcom/hughes/android/dictionary/DictionaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1061
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1062
    new-instance v3, Lcom/hughes/android/dictionary/DictionaryActivity$15;

    invoke-virtual {v1}, Landroid/widget/ListView;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 1063
    invoke-static {}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getLaunchIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-direct {v3, p0, v4, v5, v0}, Lcom/hughes/android/dictionary/DictionaryActivity$15;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Landroid/content/Context;Landroid/content/Intent;Landroid/app/Dialog;)V

    .line 1071
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1073
    invoke-virtual {v1, v2}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    .line 1076
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$16;

    invoke-direct {v2, p0, p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity$16;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Ljava/util/List;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1141
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method protected onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 0

    .line 1147
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->defocusSearchText()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 1156
    invoke-super {p0}, Landroid/app/ListActivity;->onPause()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 1162
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    .line 1163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRestoreInstanceState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "searchToken"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuickDic"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1164
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    const-string v0, "QuickDic"

    const-string v1, "onResume"

    .line 1170
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1171
    invoke-super {p0}, Landroid/app/ListActivity;->onResume()V

    .line 1172
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->showKeyboard()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 1178
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 1179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSaveInstanceState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuickDic"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1180
    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->indexIndex:I

    const-string v1, "indexIndex"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1181
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "searchToken"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method onSearchTextChange(Ljava/lang/String;)V
    .locals 3

    .line 1186
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->dictRaf:Ljava/io/RandomAccessFile;

    const-string v1, "QuickDic"

    if-nez v0, :cond_0

    const-string p1, "searchText changed during shutdown, doing nothing."

    .line 1187
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1190
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    if-nez v0, :cond_1

    const-string p1, "searchText changed without focus, doing nothing."

    .line 1191
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1194
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSearchTextChange: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1195
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    if-eqz v0, :cond_2

    const-string v0, "Interrupting currentSearchOperation."

    .line 1196
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1197
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->interrupted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1199
    :cond_2
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v0, p0, p1, v1}, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Ljava/lang/String;Lcom/hughes/android/dictionary/engine/Index;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->currentSearchOperation:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    .line 1200
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    const/4 v0, 0x0

    .line 1206
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableText:Ljava/lang/String;

    const/4 v0, -0x1

    .line 1207
    iput v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableIndex:I

    .line 1208
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method onUpDownButton(Z)V
    .locals 4

    .line 1213
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->isFiltered()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1216
    :cond_0
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    .line 1217
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/RowBase;

    const/4 v1, 0x1

    .line 1218
    invoke-virtual {v0, v1}, Lcom/hughes/android/dictionary/engine/RowBase;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    if-eq v0, v2, :cond_1

    .line 1222
    iget p1, v2, Lcom/hughes/android/dictionary/engine/TokenRow;->referenceIndex:I

    goto :goto_0

    .line 1224
    :cond_1
    iget p1, v2, Lcom/hughes/android/dictionary/engine/TokenRow;->referenceIndex:I

    sub-int/2addr p1, v1

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    .line 1228
    :cond_2
    iget p1, v2, Lcom/hughes/android/dictionary/engine/TokenRow;->referenceIndex:I

    add-int/2addr p1, v1

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1230
    :goto_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    .line 1231
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpDownButton, destIndexEntry="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "QuickDic"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1232
    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-direct {p0, v0, v3}, Lcom/hughes/android/dictionary/DictionaryActivity;->setSearchText(Ljava/lang/String;Z)V

    .line 1233
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iget p1, p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->jumpToRow(I)V

    .line 1234
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryActivity;->defocusSearchText()V

    return-void
.end method

.method setFiltered(Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V
    .locals 3

    .line 1281
    sget v0, Lcom/hughes/android/dictionary/R$id;->UpButton:I

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1282
    sget v0, Lcom/hughes/android/dictionary/R$id;->DownButton:I

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1283
    iget-object v0, p1, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->multiWordSearchResult:Ljava/util/List;

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->rowsToShow:Ljava/util/List;

    .line 1284
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->rowsToShow:Ljava/util/List;

    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->searchTokens:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method updateLangButton()V
    .locals 2

    .line 1331
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->langButton:Landroid/widget/Button;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
