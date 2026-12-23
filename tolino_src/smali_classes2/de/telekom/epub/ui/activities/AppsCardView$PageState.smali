.class final Lde/telekom/epub/ui/activities/AppsCardView$PageState;
.super Ljava/lang/Object;
.source "AppsCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AppsCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PageState"
.end annotation


# instance fields
.field final apps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field final context:Landroid/content/Context;

.field final grid:Landroid/widget/LinearLayout;

.field page:I

.field final pagePill:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 5

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->apps:Ljava/util/ArrayList;

    .line 90
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    .line 93
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->context:Landroid/content/Context;

    .line 94
    iput-object p2, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->grid:Landroid/widget/LinearLayout;

    .line 95
    iput-object p3, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->pagePill:Landroid/widget/TextView;

    .line 96
    return-void
.end method


# virtual methods
.method goNext()V
    .registers 3

    .line 110
    iget v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->pageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_13

    .line 111
    iget v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    .line 112
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->showPage()V

    .line 114
    :cond_13
    return-void
.end method

.method goPrev()V
    .registers 2

    .line 103
    iget v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    if-lez v0, :cond_b

    .line 104
    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    .line 105
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->showPage()V

    .line 107
    :cond_b
    return-void
.end method

.method pageCount()I
    .registers 3

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->apps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x8

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method showPage()V
    .registers 11

    .line 117
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->pageCount()I

    move-result v0

    .line 118
    iget v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    if-lt v1, v0, :cond_c

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    .line 119
    :cond_c
    iget v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    const/4 v2, 0x0

    if-gez v1, :cond_13

    iput v2, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    .line 120
    :cond_13
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->pagePill:Landroid/widget/TextView;

    if-eqz v1, :cond_3b

    .line 121
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAGE "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    :cond_3b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 124
    iget v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    mul-int/lit8 v0, v0, 0x8

    .line 125
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->apps:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v3, v0, 0x8

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 126
    nop

    .line 127
    :goto_51
    if-ge v0, v1, :cond_bc

    .line 128
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 129
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 130
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 131
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 134
    iget-object v5, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->context:Landroid/content/Context;

    const/high16 v7, 0x41000000    # 8.0f

    # invokes: Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I
    invoke-static {v5, v7}, Lde/telekom/epub/ui/activities/AppsCardView;->access$000(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 135
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    const/4 v4, 0x0

    :goto_77
    const/4 v5, 0x2

    if-ge v4, v5, :cond_b6

    .line 138
    if-ge v0, v1, :cond_8d

    .line 139
    iget-object v5, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->context:Landroid/content/Context;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->apps:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;

    # invokes: Lde/telekom/epub/ui/activities/AppsCardView;->card(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)Landroid/view/View;
    invoke-static {v5, v7}, Lde/telekom/epub/ui/activities/AppsCardView;->access$100(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)Landroid/view/View;

    move-result-object v5

    .line 140
    add-int/lit8 v0, v0, 0x1

    goto :goto_94

    .line 142
    :cond_8d
    new-instance v5, Landroid/view/View;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->context:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 144
    :goto_94
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 146
    iget-object v8, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->context:Landroid/content/Context;

    const/high16 v9, 0x40800000    # 4.0f

    # invokes: Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I
    invoke-static {v8, v9}, Lde/telekom/epub/ui/activities/AppsCardView;->access$000(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 147
    iget-object v8, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->context:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I
    invoke-static {v8, v9}, Lde/telekom/epub/ui/activities/AppsCardView;->access$000(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 148
    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    add-int/lit8 v4, v4, 0x1

    goto :goto_77

    .line 151
    :cond_b6
    iget-object v4, p0, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    goto :goto_51

    .line 153
    :cond_bc
    return-void
.end method
