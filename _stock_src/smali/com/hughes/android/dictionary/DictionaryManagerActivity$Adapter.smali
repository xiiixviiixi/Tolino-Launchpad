.class Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;
.super Landroid/widget/BaseAdapter;
.source "DictionaryManagerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/DictionaryManagerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Adapter"
.end annotation


# instance fields
.field final dictionaryInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/DictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V
    .locals 6

    .line 50
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->dictionaryInfos:Ljava/util/List;

    .line 51
    iget-object v0, p1, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->filterText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 52
    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    invoke-virtual {v1}, Lcom/hughes/android/dictionary/DictionaryApplication;->getAllDictionaries()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/DictionaryInfo;

    const/4 v3, 0x1

    .line 54
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    .line 55
    iget-object v4, p1, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    iget-object v5, v2, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/hughes/android/dictionary/DictionaryApplication;->getDictionaryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 56
    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    const/4 v3, 0x0

    :cond_1
    if-eqz v3, :cond_0

    .line 61
    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/hughes/android/dictionary/DictionaryInfo;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/DictionaryInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->getItem(I)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11

    .line 89
    instance-of v0, p2, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 90
    check-cast p2, Landroid/widget/LinearLayout;

    .line 91
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    goto :goto_0

    .line 93
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 96
    :goto_0
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->getItem(I)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object v0

    const/4 v1, 0x1

    .line 97
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 99
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 100
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 101
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 104
    iget-object v5, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    iget-object v5, v5, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    iget-object v6, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/hughes/android/dictionary/DictionaryApplication;->getDictionaryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 105
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v6, 0x2

    .line 106
    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 107
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x3f800000    # 1.0f

    .line 110
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 111
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "checked"

    .line 114
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 120
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 122
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    .line 126
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_1

    const-string v7, " | "

    .line 127
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    :cond_1
    iget-object v7, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    sget v8, Lcom/hughes/android/dictionary/R$string;->indexInfo:I

    new-array v9, v6, [Ljava/lang/Object;

    iget-object v10, v5, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    aput-object v10, v9, v3

    iget v5, v5, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->mainTokenCount:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v9, v1

    invoke-virtual {v7, v8, v9}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 131
    :cond_2
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {v0, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p3, 0x60000

    .line 137
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 138
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 139
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 140
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setLongClickable(Z)V

    const p3, 0x1080065

    .line 141
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 142
    new-instance p3, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter$1;

    invoke-direct {p3, p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter$1;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;I)V

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
