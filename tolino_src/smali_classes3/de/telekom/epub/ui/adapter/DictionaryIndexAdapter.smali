.class public final Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;
.super Landroid/widget/BaseAdapter;
.source "DictionaryIndexAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;,
        Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;
    }
.end annotation


# static fields
.field private static final CHAR_DASH:Ljava/util/regex/Pattern;


# instance fields
.field private final context:Landroid/content/Context;

.field private currentPageStartRowPosition:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private index:Lcom/hughes/android/dictionary/engine/Index;

.field private isTranslationLookup:Z

.field private final itemLinkClickListener:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;

.field private paddingLeftRight:I

.field private paddingNewMatchTop:I

.field private paddingTopBottom:I

.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation
.end field

.field private final textViewLongClickListenerIndex0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

.field private final textViewLongClickListenerIndex1:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

.field private final toHighlight:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "[\'\\p{L}\\p{M}\\p{N}]+"

    .line 94
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->CHAR_DASH:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/hughes/android/dictionary/engine/Index;Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;Z)V
    .locals 3

    .line 107
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 97
    new-instance v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;ILde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    .line 98
    new-instance v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, v2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;ILde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex1:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    .line 99
    iput-boolean v1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->isTranslationLookup:Z

    .line 103
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    .line 109
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    if-nez p2, :cond_0

    .line 111
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    goto :goto_0

    .line 113
    :cond_0
    iget-object p1, p2, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    .line 115
    :goto_0
    iput-object v2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->toHighlight:Ljava/util/Set;

    .line 116
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->itemLinkClickListener:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;

    .line 117
    iput-boolean p4, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->isTranslationLookup:Z

    .line 118
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->initPaddingSizes()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/hughes/android/dictionary/engine/Index;Ljava/util/List;Ljava/util/List;Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/hughes/android/dictionary/engine/Index;",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;",
            "Z)V"
        }
    .end annotation

    .line 123
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 97
    new-instance v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;ILde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    .line 98
    new-instance v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, v2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;ILde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex1:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    .line 99
    iput-boolean v1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->isTranslationLookup:Z

    .line 103
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    .line 124
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    .line 125
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 126
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    .line 127
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1, p4}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->toHighlight:Ljava/util/Set;

    .line 128
    iput-object p5, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->itemLinkClickListener:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;

    .line 129
    iput-boolean p6, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->isTranslationLookup:Z

    .line 130
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->initPaddingSizes()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;)Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;
    .locals 0

    .line 46
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->itemLinkClickListener:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;

    return-object p0
.end method

.method private createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V
    .locals 3

    .line 137
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 138
    sget-object p1, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->CHAR_DASH:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 139
    :goto_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 140
    new-instance p3, Lcom/hughes/android/util/NonLinkClickableSpan;

    const/high16 v0, -0x1000000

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

.method private getCuttedView(IILcom/hughes/android/dictionary/engine/PairEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;I)Landroid/widget/TableLayout;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    .line 171
    invoke-virtual/range {p3 .. p3}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object v2

    .line 172
    iget-object v3, v2, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 174
    new-instance v4, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v4}, Landroid/widget/TableRow$LayoutParams;-><init>()V

    const/high16 v5, 0x3f000000    # 0.5f

    .line 175
    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 176
    iget v5, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingLeftRight:I

    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->leftMargin:I

    .line 177
    iget v5, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->topMargin:I

    .line 178
    iget v5, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->bottomMargin:I

    const/4 v5, 0x0

    .line 186
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 179
    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->width:I

    .line 181
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "&#8226;"

    invoke-static {v9}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 184
    iget-object v8, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 185
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 186
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    iget-object v6, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 189
    :cond_0
    iget-object v8, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map;

    .line 190
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 191
    iget-object v6, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_1

    .line 193
    :cond_1
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    const/4 v6, 0x0

    :goto_1
    const/4 v8, 0x0

    :goto_2
    if-ge v6, v3, :cond_c

    .line 198
    new-instance v9, Landroid/widget/TableRow;

    invoke-virtual/range {p5 .. p5}, Landroid/widget/TableLayout;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 199
    new-instance v10, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v9}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 200
    new-instance v11, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v9}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 204
    iget-object v12, v2, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    .line 205
    iget-object v13, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v13, v13, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v13, :cond_2

    iget-object v13, v12, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    goto :goto_3

    :cond_2
    iget-object v13, v12, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    .line 206
    :goto_3
    iget-object v14, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v14, v14, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v14, :cond_3

    iget-object v12, v12, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    goto :goto_4

    :cond_3
    iget-object v12, v12, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    :goto_4
    if-lez v6, :cond_4

    .line 210
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 212
    :cond_4
    sget-object v14, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v10, v13, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 213
    invoke-virtual {v9, v10, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-lez v6, :cond_5

    .line 216
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 218
    :cond_5
    sget-object v14, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v11, v12, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 219
    invoke-virtual {v9, v11, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    iget-object v14, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->toHighlight:Ljava/util/Set;

    const/4 v15, 0x1

    if-eqz v14, :cond_6

    move-object/from16 v16, v14

    move-object/from16 v14, p3

    goto :goto_5

    :cond_6
    move-object/from16 v14, p3

    invoke-virtual {v14, v15}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v16

    .line 223
    invoke-virtual/range {v16 .. v16}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v16

    .line 222
    invoke-static/range {v16 .. v16}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v16

    .line 224
    :goto_5
    invoke-virtual {v10}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v17

    move-object/from16 v5, v17

    check-cast v5, Landroid/text/Spannable;

    .line 225
    invoke-interface/range {v16 .. v16}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_6
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_8

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v15, v17

    check-cast v15, Ljava/lang/String;

    move-object/from16 v17, v2

    const/4 v2, 0x0

    .line 227
    :goto_7
    invoke-virtual {v13, v15, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    move/from16 v18, v3

    const/4 v3, -0x1

    if-eq v2, v3, :cond_7

    .line 228
    new-instance v3, Landroid/text/style/StyleSpan;

    move-object/from16 v19, v4

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v2

    move-object/from16 v20, v7

    const/16 v7, 0x11

    invoke-interface {v5, v3, v2, v4, v7}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 230
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    move/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v7, v20

    goto :goto_7

    :cond_7
    move-object/from16 v2, v17

    move/from16 v3, v18

    const/4 v15, 0x1

    goto :goto_6

    :cond_8
    move-object/from16 v17, v2

    move/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v7

    .line 234
    invoke-direct {v0, v10, v5, v13}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 235
    invoke-virtual {v11}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    check-cast v2, Landroid/text/Spannable;

    invoke-direct {v0, v11, v2, v12}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 237
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    const v3, 0x7f0f01b2

    invoke-virtual {v10, v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 238
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    invoke-virtual {v11, v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 240
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v2, v2, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v2, :cond_9

    .line 241
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v11, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 242
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex1:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v10, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_8

    .line 244
    :cond_9
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v10, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 245
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex1:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v11, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 247
    :goto_8
    invoke-virtual/range {p4 .. p4}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iget v3, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingLeftRight:I

    sub-int/2addr v2, v3

    const/high16 v3, -0x80000000

    .line 248
    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v10, v4, v5}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 249
    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {v11, v2, v5}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 253
    invoke-virtual {v10}, Lde/telekom/epub/ui/views/TelekomTextView;->getMeasuredHeight()I

    move-result v2

    invoke-virtual {v11}, Lde/telekom/epub/ui/views/TelekomTextView;->getMeasuredHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 254
    iget v3, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    add-int/2addr v8, v2

    move/from16 v2, p6

    if-gt v8, v2, :cond_a

    .line 256
    invoke-virtual {v1, v9}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v17

    move/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v7, v20

    goto/16 :goto_2

    .line 258
    :cond_a
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    const/4 v3, 0x1

    add-int/lit8 v3, p1, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 259
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 260
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 261
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    iget-object v4, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 265
    :cond_b
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 266
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    iget-object v4, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    :goto_9
    return-object v1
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

    .line 302
    invoke-virtual {p6}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 303
    new-instance p6, Landroid/widget/TableRow;

    invoke-virtual {p7}, Landroid/widget/TableLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p6, v0}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_0

    .line 306
    iget v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingLeftRight:I

    iget v1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingNewMatchTop:I

    iget v2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    invoke-virtual {p6, v0, v1, v0, v2}, Landroid/widget/TableRow;->setPadding(IIII)V

    goto :goto_0

    .line 308
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingLeftRight:I

    iget v1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    invoke-virtual {p6, v0, v1, v0, v1}, Landroid/widget/TableRow;->setPadding(IIII)V

    .line 310
    :goto_0
    invoke-virtual {p7, p6}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 313
    new-instance v0, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v0, p3}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 314
    sget-object v1, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, p2, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 315
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    check-cast v1, Landroid/text/Spannable;

    invoke-direct {p0, v0, v1, p2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 316
    new-instance v1, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3, v2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;ILde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;)V

    .line 317
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const/4 v1, 0x1

    .line 318
    invoke-virtual {p7, v1}, Landroid/widget/TableLayout;->setLongClickable(Z)V

    .line 320
    new-instance v2, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v2, v3}, Landroid/widget/TableRow$LayoutParams;-><init>(I)V

    if-eqz p1, :cond_1

    const p1, 0x7f0f01b1

    .line 322
    invoke-virtual {v0, p3, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextAppearance(Landroid/content/Context;I)V

    goto :goto_1

    :cond_1
    const p1, 0x7f0f01b2

    .line 324
    invoke-virtual {v0, p3, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextAppearance(Landroid/content/Context;I)V

    :goto_1
    const/high16 p1, 0x3f800000    # 1.0f

    .line 326
    iput p1, v2, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 328
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    invoke-virtual {p6, v0}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 331
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->isTranslationLookup:Z

    if-nez p1, :cond_2

    .line 332
    new-instance p1, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;)V

    .line 338
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    check-cast p3, Landroid/text/Spannable;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p6, 0x12

    invoke-interface {p3, p1, v3, p2, p6}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 340
    invoke-virtual {p7, v1}, Landroid/widget/TableLayout;->setClickable(Z)V

    .line 341
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setClickable(Z)V

    .line 342
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 343
    new-instance p1, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;

    invoke-direct {p1, p0, p4, p5}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-object p7
.end method

.method private getView(ILcom/hughes/android/dictionary/engine/PairEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    .line 365
    invoke-virtual/range {p2 .. p2}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object v2

    .line 366
    iget-object v3, v2, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 368
    new-instance v4, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v4}, Landroid/widget/TableRow$LayoutParams;-><init>()V

    const/high16 v5, 0x3f000000    # 0.5f

    .line 369
    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->weight:F

    .line 370
    iget v5, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingLeftRight:I

    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->leftMargin:I

    .line 371
    iget v5, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->topMargin:I

    .line 372
    iget v5, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->bottomMargin:I

    const/4 v5, 0x0

    .line 373
    iput v5, v4, Landroid/widget/TableRow$LayoutParams;->width:I

    .line 375
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "&#8226;"

    invoke-static {v8}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v3, :cond_8

    .line 378
    new-instance v8, Landroid/widget/TableRow;

    invoke-virtual/range {p4 .. p4}, Landroid/widget/TableLayout;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 379
    new-instance v9, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v8}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 380
    new-instance v10, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v8}, Landroid/widget/TableRow;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 384
    iget-object v11, v2, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v11, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    .line 385
    iget-object v12, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v12, v12, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v12, :cond_0

    iget-object v12, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    goto :goto_1

    :cond_0
    iget-object v12, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    .line 386
    :goto_1
    iget-object v13, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v13, v13, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v13, :cond_1

    iget-object v11, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    goto :goto_2

    :cond_1
    iget-object v11, v11, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    :goto_2
    if-lez v7, :cond_2

    .line 390
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 392
    :cond_2
    sget-object v13, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v9, v12, v13}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 393
    invoke-virtual {v8, v9, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-lez v7, :cond_3

    .line 399
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 401
    :cond_3
    sget-object v13, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v10, v11, v13}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 402
    invoke-virtual {v8, v10, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    iget-object v13, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->toHighlight:Ljava/util/Set;

    const/4 v14, 0x1

    if-eqz v13, :cond_4

    move-object v15, v13

    move-object/from16 v13, p2

    goto :goto_3

    :cond_4
    move-object/from16 v13, p2

    invoke-virtual {v13, v14}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v15

    .line 406
    invoke-virtual {v15}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v15

    .line 405
    invoke-static {v15}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v15

    .line 407
    :goto_3
    invoke-virtual {v9}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Landroid/text/Spannable;

    .line 408
    invoke-interface {v15}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_4
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v14, v16

    check-cast v14, Ljava/lang/String;

    move-object/from16 v16, v2

    const/4 v2, 0x0

    .line 410
    :goto_5
    invoke-virtual {v12, v14, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    move/from16 v17, v3

    const/4 v3, -0x1

    if-eq v2, v3, :cond_5

    .line 411
    new-instance v3, Landroid/text/style/StyleSpan;

    move-object/from16 v18, v4

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v19

    add-int v4, v2, v19

    move-object/from16 v19, v6

    const/16 v6, 0x11

    invoke-interface {v5, v3, v2, v4, v6}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 413
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    move/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v6, v19

    goto :goto_5

    :cond_5
    move-object/from16 v2, v16

    move/from16 v3, v17

    const/4 v14, 0x1

    goto :goto_4

    :cond_6
    move-object/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v6

    .line 417
    invoke-direct {v0, v9, v5, v12}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 418
    invoke-virtual {v10}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    check-cast v2, Landroid/text/Spannable;

    invoke-direct {v0, v10, v2, v11}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->createTokenLinkSpans(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    .line 420
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    const v3, 0x7f0f01b2

    invoke-virtual {v9, v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 421
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    invoke-virtual {v10, v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 423
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-boolean v2, v2, Lcom/hughes/android/dictionary/engine/Index;->swapPairEntries:Z

    if-eqz v2, :cond_7

    .line 424
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v10, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 425
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex1:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v9, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_6

    .line 427
    :cond_7
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v9, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 428
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->textViewLongClickListenerIndex1:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;

    invoke-virtual {v10, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 431
    :goto_6
    invoke-virtual {v1, v8}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, v16

    move/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v6, v19

    const/4 v5, 0x0

    goto/16 :goto_0

    :cond_8
    return-object v1
.end method

.method private getView(Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
    .locals 12

    .line 356
    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/HtmlEntry;

    move-result-object v0

    const/4 v1, 0x1

    .line 357
    invoke-virtual {p1, v1}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object p1

    .line 358
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-object v4, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->entrySource:Lcom/hughes/android/dictionary/engine/EntrySource;

    .line 359
    invoke-virtual {v4}, Lcom/hughes/android/dictionary/engine/EntrySource;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    const v1, 0x7f0e0432

    .line 358
    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 359
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 360
    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v9

    const/4 v7, 0x0

    move-object v4, p0

    move-object v10, p2

    move-object v11, p3

    .line 358
    invoke-direct/range {v4 .. v11}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getPossibleLinkToHtmlEntryView(ZLjava/lang/String;ZLjava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1
.end method

.method private getView(Lcom/hughes/android/dictionary/engine/TokenRow;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
    .locals 9

    .line 462
    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/TokenRow;->getIndexEntry()Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object v0

    .line 463
    iget-object v3, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    iget-boolean v4, p1, Lcom/hughes/android/dictionary/engine/TokenRow;->hasMainEntry:Z

    iget-object v5, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    const/4 v2, 0x1

    const/4 v6, 0x0

    move-object v1, p0

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getPossibleLinkToHtmlEntryView(ZLjava/lang/String;ZLjava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1
.end method

.method private initPaddingSizes()V
    .locals 2

    .line 469
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602c4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingLeftRight:I

    .line 470
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06031c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingNewMatchTop:I

    .line 472
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06031d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->paddingTopBottom:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getCuttedView(IIILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 153
    new-instance v5, Landroid/widget/TableLayout;

    invoke-virtual {p4}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v5

    .line 157
    :cond_0
    instance-of v1, v0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    if-eqz v1, :cond_1

    .line 158
    move-object v3, v0

    check-cast v3, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v4, p4

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getCuttedView(IILcom/hughes/android/dictionary/engine/PairEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;I)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 159
    :cond_1
    instance-of p1, v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    if-eqz p1, :cond_2

    .line 160
    check-cast v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    invoke-direct {p0, v0, p4, v5}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getView(Lcom/hughes/android/dictionary/engine/TokenRow;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 161
    :cond_2
    instance-of p1, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    if-eqz p1, :cond_3

    .line 162
    check-cast v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    invoke-direct {p0, v0, p4, v5}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getView(Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 164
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

.method public getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;
    .locals 1

    .line 278
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/RowBase;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 46
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 289
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 291
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/RowBase;->index()I

    move-result p1

    int-to-long v0, p1

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    :goto_0
    return-wide v0
.end method

.method public bridge synthetic getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 46
    invoke-virtual {p0, p1, p2, p3}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/widget/TableLayout;
    .locals 2

    .line 440
    instance-of v0, p2, Landroid/widget/TableLayout;

    if-eqz v0, :cond_0

    .line 441
    check-cast p2, Landroid/widget/TableLayout;

    .line 442
    invoke-virtual {p2}, Landroid/widget/TableLayout;->removeAllViews()V

    goto :goto_0

    .line 444
    :cond_0
    new-instance p2, Landroid/widget/TableLayout;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 446
    :goto_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getItem(I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object v0

    if-nez v0, :cond_1

    return-object p2

    .line 449
    :cond_1
    instance-of v1, v0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    if-eqz v1, :cond_2

    .line 450
    check-cast v0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    invoke-direct {p0, p1, v0, p3, p2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getView(ILcom/hughes/android/dictionary/engine/PairEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 451
    :cond_2
    instance-of p1, v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    if-eqz p1, :cond_3

    .line 452
    check-cast v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    invoke-direct {p0, v0, p3, p2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getView(Lcom/hughes/android/dictionary/engine/TokenRow;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 453
    :cond_3
    instance-of p1, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    if-eqz p1, :cond_4

    .line 454
    check-cast v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    invoke-direct {p0, v0, p3, p2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getView(Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;

    move-result-object p1

    return-object p1

    .line 456
    :cond_4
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

.method public updateIndex(Lcom/hughes/android/dictionary/engine/Index;Z)V
    .locals 0

    .line 478
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    if-nez p1, :cond_0

    .line 480
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    goto :goto_0

    .line 482
    :cond_0
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->rows:Ljava/util/List;

    .line 484
    :goto_0
    iput-boolean p2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->isTranslationLookup:Z

    .line 485
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->currentPageStartRowPosition:Ljava/util/Map;

    return-void
.end method
