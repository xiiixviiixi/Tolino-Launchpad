.class final Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;
.super Landroid/widget/BaseAdapter;
.source "DictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "IndexAdapter"
.end annotation


# static fields
.field private static final PADDING_DEFAULT_DP:F = 8.0f

.field private static final PADDING_LARGE_DP:F = 16.0f


# instance fields
.field final index:Lcom/hughes/android/dictionary/engine/Index;

.field private mPaddingDefault:I

.field private mPaddingLarge:I

.field final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

.field final toHighlight:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 113
    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 114
    iget-object p1, p2, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->rows:Ljava/util/List;

    const/4 p1, 0x0

    .line 115
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->toHighlight:Ljava/util/Set;

    .line 116
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getMetrics()V

    return-void
.end method

.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/Index;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hughes/android/dictionary/engine/Index;",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 121
    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 122
    iput-object p3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->rows:Ljava/util/List;

    .line 123
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1, p4}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->toHighlight:Ljava/util/Set;

    .line 124
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getMetrics()V

    return-void
.end method

.method private getMetrics()V
    .locals 3

    .line 148
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v1, v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 150
    iput v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->mPaddingDefault:I

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v0, v0, v1

    add-float/2addr v0, v2

    float-to-int v0, v0

    .line 151
    iput v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->mPaddingLarge:I

    return-void
.end method

.method private getPossibleLinkToHtmlEntryView(ZLjava/lang/String;ZLjava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
            ">;",
            "Ljava/lang/String;",
            "Landroid/view/ViewGroup;",
            "Landroid/widget/TableLayout;",
            ")",
            "Landroid/widget/TableLayout;"
        }
    .end annotation

    .line 158
    invoke-virtual {p6}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 160
    new-instance p6, Landroid/widget/TableRow;

    invoke-virtual {p7}, Landroid/widget/TableLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p6, v0}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 162
    iget v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->mPaddingDefault:I

    invoke-virtual {p6, v1, v1, v1, v0}, Landroid/widget/TableRow;->setPadding(IIII)V

    goto :goto_0

    .line 164
    :cond_0
    iget v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->mPaddingLarge:I

    iget v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->mPaddingDefault:I

    invoke-virtual {p6, v1, v2, v2, v0}, Landroid/widget/TableRow;->setPadding(IIII)V

    .line 166
    :goto_0
    invoke-virtual {p7, p6}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 169
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 170
    sget-object p3, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v1, p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 171
    iget-object p3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    check-cast v2, Landroid/text/Spannable;

    invoke-static {p3, v1, v2, p2}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$000(Lcom/hughes/android/dictionary/DictionaryActivity;Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 172
    new-instance p3, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    const/4 v3, 0x0

    invoke-direct {p3, v2, v0, v3}, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;ILcom/hughes/android/dictionary/DictionaryActivity$1;)V

    .line 173
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const/4 p3, 0x1

    .line 174
    invoke-virtual {p7, p3}, Landroid/widget/TableLayout;->setLongClickable(Z)V

    .line 178
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->typeface:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 179
    new-instance v2, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v2, v0}, Landroid/widget/TableRow$LayoutParams;-><init>(I)V

    const/4 v3, 0x2

    if-eqz p1, :cond_1

    .line 181
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget p1, p1, Lcom/hughes/android/dictionary/DictionaryActivity;->fontSizeSp:I

    mul-int/lit8 p1, p1, 0x4

    div-int/lit8 p1, p1, 0x3

    int-to-float p1, p1

    invoke-virtual {v1, v3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    goto :goto_1

    .line 183
    :cond_1
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget p1, p1, Lcom/hughes/android/dictionary/DictionaryActivity;->fontSizeSp:I

    int-to-float p1, p1

    invoke-virtual {v1, v3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    :goto_1
    const/high16 p1, 0x3f800000    # 1.0f

    .line 185
    iput p1, v2, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 187
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    invoke-virtual {p6, v1}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 190
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 191
    new-instance p1, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$1;

    invoke-direct {p1, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$1;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;)V

    .line 197
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p6

    check-cast p6, Landroid/text/Spannable;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v2, 0x12

    invoke-interface {p6, p1, v0, p2, v2}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 199
    invoke-virtual {p7, p3}, Landroid/widget/TableLayout;->setClickable(Z)V

    .line 200
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 201
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 202
    new-instance p1, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;

    invoke-direct {p1, p0, p4, p5}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-object p7
.end method

.method private getView(ILcom/hughes/android/dictionary/engine/PairEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    .line 228
    invoke-virtual/range {p2 .. p2}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object v2

    .line 229
    iget-object v3, v2, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 231
    new-instance v4, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v4}, Landroid/widget/TableRow$LayoutParams;-><init>()V

    const/high16 v5, 0x3f000000    # 0.5f

    .line 232
    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 233
    iget v5, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->mPaddingLarge:I

    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->leftMargin:I

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x1

    if-ge v6, v3, :cond_8

    .line 236
    new-instance v8, Landroid/widget/TableRow;

    invoke-virtual/range {p4 .. p4}, Landroid/widget/TableLayout;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 238
    new-instance v9, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 239
    new-instance v10, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v11, " \u2022 "

    if-lez v6, :cond_0

    .line 243
    new-instance v12, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 244
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    invoke-virtual {v8, v12}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 247
    :cond_0
    invoke-virtual {v8, v9, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    new-instance v12, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v13, " "

    .line 249
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    invoke-virtual {v8, v12}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    if-lez v6, :cond_1

    .line 252
    new-instance v12, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    invoke-virtual {v8, v12}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 256
    :cond_1
    invoke-virtual {v8, v10, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setWidth(I)V

    .line 258
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setWidth(I)V

    .line 262
    iget-object v11, v2, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v11, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    .line 263
    iget-object v12, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v12, v12, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v12, :cond_2

    iget-object v12, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    goto :goto_1

    :cond_2
    iget-object v12, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    .line 264
    :goto_1
    iget-object v13, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v13, v13, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v13, :cond_3

    iget-object v11, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object v11, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    .line 266
    :goto_2
    sget-object v13, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v9, v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 267
    sget-object v13, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v10, v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 270
    iget-object v13, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->toHighlight:Ljava/util/Set;

    if-eqz v13, :cond_4

    move-object v14, v13

    move-object/from16 v13, p2

    goto :goto_3

    :cond_4
    move-object/from16 v13, p2

    .line 271
    invoke-virtual {v13, v7}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v14

    invoke-virtual {v14}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v14

    .line 270
    invoke-static {v14}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v14

    .line 272
    :goto_3
    invoke-virtual {v9}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v15

    check-cast v15, Landroid/text/Spannable;

    .line 273
    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Ljava/lang/String;

    const/4 v7, 0x0

    .line 275
    :goto_5
    invoke-virtual {v12, v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v7

    move-object/from16 v17, v2

    const/4 v2, -0x1

    if-eq v7, v2, :cond_5

    .line 276
    new-instance v2, Landroid/text/style/StyleSpan;

    move/from16 v18, v3

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v7

    move-object/from16 v19, v4

    const/16 v4, 0x11

    invoke-interface {v15, v2, v7, v3, v4}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 278
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v7, v2

    move-object/from16 v2, v17

    move/from16 v3, v18

    move-object/from16 v4, v19

    goto :goto_5

    :cond_5
    move-object/from16 v2, v17

    const/4 v7, 0x1

    goto :goto_4

    :cond_6
    move-object/from16 v17, v2

    move/from16 v18, v3

    move-object/from16 v19, v4

    .line 282
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-static {v2, v9, v15, v12}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$000(Lcom/hughes/android/dictionary/DictionaryActivity;Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 283
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v10}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    check-cast v3, Landroid/text/Spannable;

    invoke-static {v2, v10, v3, v11}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$000(Lcom/hughes/android/dictionary/DictionaryActivity;Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 285
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->typeface:Landroid/graphics/Typeface;

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 286
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->typeface:Landroid/graphics/Typeface;

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 287
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->fontSizeSp:I

    int-to-float v2, v2

    const/4 v3, 0x2

    invoke-virtual {v9, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 288
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->fontSizeSp:I

    int-to-float v2, v2

    invoke-virtual {v10, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 291
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v2, v2, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v2, :cond_7

    .line 292
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->textViewLongClickListenerIndex0:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 293
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->textViewLongClickListenerIndex1:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_6

    .line 295
    :cond_7
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->textViewLongClickListenerIndex0:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 296
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->textViewLongClickListenerIndex1:Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 299
    :goto_6
    invoke-virtual {v1, v8}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v17

    move/from16 v3, v18

    move-object/from16 v4, v19

    goto/16 :goto_0

    :cond_8
    const/high16 v2, 0x60000

    .line 304
    invoke-virtual {v1, v2}, Landroid/widget/TableLayout;->setDescendantFocusability(I)V

    const/4 v2, 0x1

    .line 305
    invoke-virtual {v1, v2}, Landroid/widget/TableLayout;->setClickable(Z)V

    .line 306
    invoke-virtual {v1, v2}, Landroid/widget/TableLayout;->setFocusable(Z)V

    .line 307
    invoke-virtual {v1, v2}, Landroid/widget/TableLayout;->setLongClickable(Z)V

    const v2, 0x1080065

    .line 308
    invoke-virtual {v1, v2}, Landroid/widget/TableLayout;->setBackgroundResource(I)V

    .line 309
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;

    move/from16 v3, p1

    invoke-direct {v2, v0, v3}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TableLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private getView(Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
    .locals 11

    .line 219
    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/HtmlEntry;

    move-result-object v0

    const/4 v1, 0x1

    .line 220
    invoke-virtual {p1, v1}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v2

    .line 221
    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    sget v4, Lcom/hughes/android/dictionary/R$string;->seeAlso:I

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    iget-object v6, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->entrySource:Lcom/hughes/android/dictionary/engine/EntrySource;

    .line 222
    invoke-virtual {v6}, Lcom/hughes/android/dictionary/engine/EntrySource;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Lcom/hughes/android/dictionary/DictionaryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 223
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v2}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    move-object v9, p2

    move-object v10, p3

    .line 221
    invoke-direct/range {v3 .. v10}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getPossibleLinkToHtmlEntryView(ZLjava/lang/String;ZLjava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object v0

    return-object v0
.end method

.method private getView(Lcom/hughes/android/dictionary/engine/TokenRow;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
    .locals 9

    .line 344
    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/TokenRow;->getIndexEntry()Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object v0

    .line 345
    iget-object v3, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    iget-boolean v4, p1, Lcom/hughes/android/dictionary/engine/TokenRow;->hasMainEntry:Z

    iget-object v5, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    const/4 v2, 0x1

    const/4 v6, 0x0

    move-object v1, p0

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v1 .. v8}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getPossibleLinkToHtmlEntryView(ZLjava/lang/String;ZLjava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->rows:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/RowBase;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 101
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 142
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/RowBase;->index()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public bridge synthetic getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 101
    invoke-virtual {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/widget/TableLayout;
    .locals 2

    .line 324
    instance-of v0, p2, Landroid/widget/TableLayout;

    if-eqz v0, :cond_0

    .line 325
    check-cast p2, Landroid/widget/TableLayout;

    .line 326
    invoke-virtual {p2}, Landroid/widget/TableLayout;->removeAllViews()V

    goto :goto_0

    .line 328
    :cond_0
    new-instance p2, Landroid/widget/TableLayout;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 330
    :goto_0
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object v0

    .line 331
    instance-of v1, v0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    if-eqz v1, :cond_1

    .line 332
    check-cast v0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    invoke-direct {p0, p1, v0, p3, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getView(ILcom/hughes/android/dictionary/engine/PairEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 333
    :cond_1
    instance-of p1, v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    if-eqz p1, :cond_2

    .line 334
    check-cast v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    invoke-direct {p0, v0, p3, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getView(Lcom/hughes/android/dictionary/engine/TokenRow;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 335
    :cond_2
    instance-of p1, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    if-eqz p1, :cond_3

    .line 336
    check-cast v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    invoke-direct {p0, v0, p3, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getView(Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 338
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unsupported Row type: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
