.class public Lde/telekom/epub/ui/adapter/TocListAdapter;
.super Landroid/widget/BaseAdapter;
.source "TocListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;,
        Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;
    }
.end annotation


# instance fields
.field private currentTocIndex:I

.field private final document:Lde/telekom/epub/dom/rmsdk/RMDocument;

.field private fontColorGrey:I

.field private fontColorNormal:I

.field private final inflater:Landroid/view/LayoutInflater;

.field private final isReadium:Z

.field private numberOfElementsPerPage:I

.field private final tocEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final tocItemClickListener:Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;

.field private tocLevelTabSize:I

.field private final viewDimensionRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/LayoutInflater;Ljava/util/List;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/LayoutInflater;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;",
            "Lde/telekom/epub/dom/interfaces/Document;",
            "Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;",
            "Z)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 49
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->viewDimensionRect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->currentTocIndex:I

    const/16 v0, 0x8

    .line 55
    iput v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->numberOfElementsPerPage:I

    if-eqz p3, :cond_1

    if-eqz p1, :cond_0

    .line 74
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocEntries:Ljava/util/List;

    .line 75
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 76
    check-cast p4, Lde/telekom/epub/dom/rmsdk/RMDocument;

    iput-object p4, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->document:Lde/telekom/epub/dom/rmsdk/RMDocument;

    .line 77
    iput-boolean p6, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->isReadium:Z

    .line 78
    iput-object p5, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocItemClickListener:Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;

    .line 80
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f050046

    .line 81
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->fontColorNormal:I

    const p2, 0x7f050047

    .line 82
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->fontColorGrey:I

    const p2, 0x7f060314

    .line 83
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocLevelTabSize:I

    return-void

    .line 72
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context can\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 69
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "list of toc entries can\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/TocListAdapter;)Landroid/graphics/Rect;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->viewDimensionRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/TocListAdapter;)Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocItemClickListener:Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;

    return-object p0
.end method

.method private getTocPageNumber(Lde/telekom/epub/business/beans/BeanTocEntry;)I
    .locals 4

    .line 208
    iget-boolean v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->isReadium:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage()D

    move-result-wide v0

    double-to-int v1, v0

    if-eqz v1, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 214
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->document:Lde/telekom/epub/dom/rmsdk/RMDocument;

    if-eqz v0, :cond_2

    .line 215
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v2

    double-to-int p1, v2

    if-eq p1, v1, :cond_1

    add-int/lit8 v1, p1, 0x1

    goto :goto_0

    :cond_1
    move v1, p1

    :cond_2
    :goto_0
    return v1
.end method

.method private initChapterNameView(Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;Lde/telekom/epub/business/beans/BeanTocEntry;I)V
    .locals 4

    .line 188
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocLevel()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 191
    iget-object v1, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v2, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_HAL:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    goto :goto_0

    .line 193
    :cond_0
    iget-object v1, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v2, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    :goto_0
    sub-int/2addr p2, v0

    .line 195
    iget v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocLevelTabSize:I

    mul-int p2, p2, v0

    .line 196
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v1, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaddingTop()I

    move-result v1

    iget-object v2, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 197
    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaddingRight()I

    move-result v2

    iget-object v3, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaddingBottom()I

    move-result v3

    .line 196
    invoke-virtual {v0, p2, v1, v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    .line 199
    iget p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->currentTocIndex:I

    if-ne p3, p2, :cond_1

    .line 200
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object p2, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_FET:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    goto :goto_1

    .line 202
    :cond_1
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object p2, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    :goto_1
    return-void
.end method

.method private initTocPageNumberView(Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;Lde/telekom/epub/business/beans/BeanTocEntry;I)V
    .locals 1

    .line 167
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/adapter/TocListAdapter;->getTocPageNumber(Lde/telekom/epub/business/beans/BeanTocEntry;)I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 169
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, ""

    .line 173
    :goto_0
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->location:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->currentTocIndex:I

    if-ne p3, p2, :cond_1

    .line 176
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->currentChapterIndicator:Landroid/view/View;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 177
    iget p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->fontColorNormal:I

    .line 178
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->location:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v0, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_FET:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    goto :goto_1

    .line 180
    :cond_1
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->currentChapterIndicator:Landroid/view/View;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 181
    iget p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->fontColorGrey:I

    .line 182
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->location:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v0, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    invoke-virtual {p3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    .line 184
    :goto_1
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->location:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lde/telekom/epub/business/beans/BeanTocEntry;
    .locals 1

    .line 104
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/TocListAdapter;->getCount()I

    move-result v0

    if-le v0, p1, :cond_0

    .line 105
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanTocEntry;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/TocListAdapter;->getItem(I)Lde/telekom/epub/business/beans/BeanTocEntry;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 125
    iget-object p3, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->tocEntries:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/business/beans/BeanTocEntry;

    if-nez p2, :cond_0

    .line 128
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0b014a

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 129
    new-instance v0, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;-><init>(Lde/telekom/epub/ui/adapter/TocListAdapter$1;)V

    const v1, 0x7f0806a9

    .line 131
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0806ac

    .line 133
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->location:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0806ab

    .line 134
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->elementSeparatorLine:Landroid/view/View;

    const v1, 0x7f0806aa

    .line 135
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->currentChapterIndicator:Landroid/view/View;

    .line 136
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 138
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;

    .line 141
    :goto_0
    invoke-direct {p0, v0, p3, p1}, Lde/telekom/epub/ui/adapter/TocListAdapter;->initChapterNameView(Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;Lde/telekom/epub/business/beans/BeanTocEntry;I)V

    .line 142
    invoke-direct {p0, v0, p3, p1}, Lde/telekom/epub/ui/adapter/TocListAdapter;->initTocPageNumberView(Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;Lde/telekom/epub/business/beans/BeanTocEntry;I)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez p1, :cond_1

    add-int/2addr p1, v1

    .line 145
    iget v3, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->numberOfElementsPerPage:I

    rem-int/2addr p1, v3

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 146
    :goto_1
    iget-object p1, v0, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;->elementSeparatorLine:Landroid/view/View;

    if-eqz v1, :cond_2

    const/16 v2, 0x8

    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 148
    new-instance p1, Lde/telekom/epub/ui/adapter/TocListAdapter$1;

    invoke-direct {p1, p0, p3}, Lde/telekom/epub/ui/adapter/TocListAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/TocListAdapter;Lde/telekom/epub/business/beans/BeanTocEntry;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p2
.end method

.method public setCurrentTocIndex(I)V
    .locals 0

    .line 87
    iput p1, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->currentTocIndex:I

    return-void
.end method

.method public setNumberOfElementsPerPage(I)V
    .locals 0

    .line 225
    iput p1, p0, Lde/telekom/epub/ui/adapter/TocListAdapter;->numberOfElementsPerPage:I

    return-void
.end method
