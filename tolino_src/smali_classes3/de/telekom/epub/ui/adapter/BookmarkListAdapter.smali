.class public Lde/telekom/epub/ui/adapter/BookmarkListAdapter;
.super Landroid/widget/BaseAdapter;
.source "BookmarkListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;,
        Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;,
        Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;,
        Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;,
        Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkComparator;
    }
.end annotation


# instance fields
.field private final bookmarkItemClickListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;

.field private bookmarks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmark;",
            ">;"
        }
    .end annotation
.end field

.field private final changeBookmarkListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;

.field private comments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private controller:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;

.field private dateFormat:Ljava/lang/String;

.field private final deleteBookmarkListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;

.field private dogears:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation
.end field

.field private editMode:Z

.field private final inflater:Landroid/view/LayoutInflater;

.field private locationAndTimeFormat:Ljava/lang/String;

.field private numberOfBookmarkListElements:I

.field private paddingRightDefaultMode:I

.field private final viewDimensionRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/LayoutInflater;Ljava/util/List;Ljava/util/List;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/LayoutInflater;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;",
            "Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;",
            "Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;",
            "Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;",
            "Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;",
            "I)V"
        }
    .end annotation

    .line 108
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->controller:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;

    .line 98
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->viewDimensionRect:Landroid/graphics/Rect;

    if-nez p3, :cond_0

    .line 110
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    if-nez p4, :cond_1

    .line 113
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    :cond_1
    if-eqz p1, :cond_2

    .line 118
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->dogears:Ljava/util/List;

    .line 119
    iput-object p4, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->comments:Ljava/util/List;

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->context:Landroid/content/Context;

    const v0, 0x7f0e00ad

    .line 121
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->dateFormat:Ljava/lang/String;

    const v0, 0x7f0e05e1

    .line 122
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->locationAndTimeFormat:Ljava/lang/String;

    .line 123
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0601a8

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->paddingRightDefaultMode:I

    .line 124
    iput-object p5, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->deleteBookmarkListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;

    .line 125
    iput-object p6, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->changeBookmarkListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;

    .line 126
    iput-object p7, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->controller:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;

    .line 127
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 128
    invoke-direct {p0, p3, p4}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->createBookmarkList(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarks:Ljava/util/List;

    .line 129
    iput-object p8, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarkItemClickListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;

    .line 130
    iput p9, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->numberOfBookmarkListElements:I

    const/4 p1, 0x0

    .line 131
    iput-boolean p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->editMode:Z

    return-void

    .line 116
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context can\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->controller:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->deleteBookmarkListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/content/Context;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->changeBookmarkListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Landroid/graphics/Rect;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->viewDimensionRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarkItemClickListener:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;

    return-object p0
.end method

.method private calculatePageNumber(Ljava/lang/String;)D
    .locals 2

    if-eqz p1, :cond_1

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->controller:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;

    if-nez v0, :cond_0

    goto :goto_0

    .line 140
    :cond_0
    invoke-interface {v0, p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0

    :cond_1
    :goto_0
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method private createBookmarkList(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmark;",
            ">;"
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 146
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDogear;

    if-eqz v1, :cond_0

    .line 148
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 151
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanComment;

    if-eqz p2, :cond_2

    .line 153
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 156
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->controller:Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;

    if-eqz p1, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 157
    new-instance p1, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkComparator;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkComparator;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$1;)V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_4
    return-object v0
.end method

.method private getCommentView(Lde/telekom/epub/business/beans/BeanComment;)Landroid/view/View;
    .locals 12

    .line 169
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->hasSetCommentToHighlight()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v3, 0x7f0b0149

    invoke-virtual {v0, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f0806a8

    .line 178
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0806a7

    .line 179
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f0806a6

    .line 181
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 183
    iget-object v5, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f090030

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    .line 185
    iget-object v6, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f09002f

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    goto :goto_0

    .line 188
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v3, 0x7f0b0148

    invoke-virtual {v0, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v3, 0x7f0806a5

    .line 190
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f0806a4

    .line 192
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 194
    iget-object v5, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f09002e

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    const/4 v5, 0x0

    :goto_0
    const v7, 0x7f08069f

    .line 198
    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    const v8, 0x7f0806a0

    .line 199
    invoke-virtual {v0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    const-string v9, ""

    if-eqz v2, :cond_2

    .line 202
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getMarkerComment()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_1

    move-object v10, v9

    .line 206
    :cond_1
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    invoke-virtual {v2}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v10

    .line 208
    new-instance v11, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$1;

    invoke-direct {v11, p0, v2, v5}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Landroid/widget/TextView;I)V

    invoke-virtual {v10, v11}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 236
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getMarkedBookText()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    move-object v9, v2

    .line 240
    :goto_1
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 241
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 243
    :cond_4
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    invoke-virtual {v3}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    .line 245
    new-instance v5, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;

    invoke-direct {v5, p0, v3, v6}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$2;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Landroid/widget/TextView;I)V

    invoke-virtual {v2, v5}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 269
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getLastEdited()J

    move-result-wide v5

    invoke-direct {p0, v2, v5, v6}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getLocationAndDateString(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v2

    .line 270
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    iget-boolean v2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->editMode:Z

    const/16 v3, 0x8

    if-eqz v2, :cond_5

    .line 273
    invoke-virtual {v7, v1}, Landroid/view/View;->setVisibility(I)V

    .line 274
    new-instance v2, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$3;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Lde/telekom/epub/business/beans/BeanComment;)V

    invoke-virtual {v7, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 301
    :cond_5
    invoke-virtual {v7, v3}, Landroid/view/View;->setVisibility(I)V

    .line 304
    :goto_2
    iget-boolean v2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->editMode:Z

    if-eqz v2, :cond_6

    .line 305
    invoke-virtual {v8, v1}, Landroid/view/View;->setVisibility(I)V

    .line 306
    new-instance v1, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$4;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Lde/telekom/epub/business/beans/BeanComment;)V

    invoke-virtual {v8, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 316
    :cond_6
    invoke-virtual {v8, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    return-object v0
.end method

.method private getDogearView(Lde/telekom/epub/business/beans/BeanDogear;)Landroid/view/View;
    .locals 7

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0b0147

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0806a3

    .line 333
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0806a2

    .line 334
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0806a1

    .line 335
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 337
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getName()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    const-string v4, ""

    .line 341
    :cond_0
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1

    .line 342
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 344
    :cond_1
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    invoke-virtual {v1}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v4

    .line 346
    new-instance v5, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;

    invoke-direct {v5, p0, v1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$5;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 367
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getModified()J

    move-result-wide v4

    invoke-direct {p0, v1, v4, v5}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getLocationAndDateString(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v1

    .line 368
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    iget-boolean v1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->editMode:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 373
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 374
    new-instance v1, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$6;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$6;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Lde/telekom/epub/business/beans/BeanDogear;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 401
    :cond_2
    iget v2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->paddingRightDefaultMode:I

    const/16 p1, 0x8

    .line 402
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 404
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    return-object v0
.end method

.method private getLocationAndDateString(Ljava/lang/String;J)Ljava/lang/String;
    .locals 3

    .line 410
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide v0

    .line 411
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->dateFormat:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/high16 p2, -0x4010000000000000L    # -1.0

    cmpl-double v2, v0, p2

    if-eqz v2, :cond_0

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, p2

    .line 414
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->locationAndTimeFormat:Ljava/lang/String;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v2, 0x0

    double-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, v2

    const/4 v0, 0x1

    aput-object p1, p3, v0

    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method


# virtual methods
.method public getComments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->comments:Ljava/util/List;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .line 327
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 428
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getCount()I

    move-result v0

    if-le v0, p1, :cond_0

    .line 429
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 450
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/business/beans/BeanBookmark;

    if-eqz p3, :cond_1

    .line 452
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanBookmark;->getBookmarkType()I

    move-result v0

    if-nez v0, :cond_0

    .line 455
    move-object p2, p3

    check-cast p2, Lde/telekom/epub/business/beans/BeanDogear;

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getDogearView(Lde/telekom/epub/business/beans/BeanDogear;)Landroid/view/View;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 457
    move-object p2, p3

    check-cast p2, Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->getCommentView(Lde/telekom/epub/business/beans/BeanComment;)Landroid/view/View;

    move-result-object p2

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    .line 461
    new-instance p2, Landroid/view/View;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->context:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 463
    :cond_2
    new-instance v0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;

    invoke-direct {v0, p0, p3}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter$7;-><init>(Lde/telekom/epub/ui/adapter/BookmarkListAdapter;Lde/telekom/epub/business/beans/BeanBookmark;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 479
    iget p3, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->numberOfBookmarkListElements:I

    invoke-static {p1, p2, p3}, Lde/telekom/epub/utils/Utils;->adjustListElement(ILandroid/view/View;I)V

    return-object p2
.end method

.method public isEditMode()Z
    .locals 1

    .line 490
    iget-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->editMode:Z

    return v0
.end method

.method public setComments(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 496
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 498
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->comments:Ljava/util/List;

    .line 499
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 500
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->dogears:Ljava/util/List;

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->createBookmarkList(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarks:Ljava/util/List;

    .line 501
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setDogears(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 507
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 509
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->dogears:Ljava/util/List;

    .line 510
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 511
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->comments:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->createBookmarkList(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->bookmarks:Ljava/util/List;

    .line 512
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setEditMode(Z)V
    .locals 0

    .line 522
    iput-boolean p1, p0, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->editMode:Z

    return-void
.end method
