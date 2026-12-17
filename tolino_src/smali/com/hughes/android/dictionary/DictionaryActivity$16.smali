.class Lcom/hughes/android/dictionary/DictionaryActivity$16;
.super Landroid/widget/BaseAdapter;
.source "DictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->onLanguageButtonLongClick(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$installedDicts:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Ljava/util/List;Landroid/app/Dialog;)V
    .locals 0

    .line 1076
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->val$installedDicts:Ljava/util/List;

    iput-object p3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 1080
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->val$installedDicts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/hughes/android/dictionary/DictionaryInfo;
    .locals 1

    .line 1086
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->val$installedDicts:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/DictionaryInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 1076
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$16;->getItem(I)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 1098
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$16;->getItem(I)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object p1

    .line 1100
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1102
    :goto_0
    iget-object v2, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 1104
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "-"

    .line 1105
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1106
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1109
    :cond_0
    iget-object v2, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    .line 1110
    new-instance v3, Landroid/widget/Button;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1111
    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1112
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryActivity$16$1;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v5, v5, Lcom/hughes/android/dictionary/DictionaryActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    iget-object v6, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    .line 1113
    invoke-virtual {v5, v6}, Lcom/hughes/android/dictionary/DictionaryApplication;->getPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iget-object v6, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v6, v6, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    .line 1114
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1112
    invoke-static {v5, v1, v6}, Lcom/hughes/android/dictionary/DictionaryActivity;->getLaunchIntent(Ljava/io/File;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    invoke-direct {v2, p0, v4, v5}, Lcom/hughes/android/dictionary/DictionaryActivity$16$1;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity$16;Landroid/content/Context;Landroid/content/Intent;)V

    .line 1122
    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1123
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1127
    :cond_1
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {v1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1128
    iget-object p3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object p3, p3, Lcom/hughes/android/dictionary/DictionaryActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-virtual {p3, p1}, Lcom/hughes/android/dictionary/DictionaryApplication;->getDictionaryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1129
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1130
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p1, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1132
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/high16 p3, 0x3f800000    # 1.0f

    .line 1133
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1134
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1135
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p2
.end method
