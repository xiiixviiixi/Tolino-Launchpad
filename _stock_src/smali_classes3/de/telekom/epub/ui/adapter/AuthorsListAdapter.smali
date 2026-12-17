.class public Lde/telekom/epub/ui/adapter/AuthorsListAdapter;
.super Landroid/widget/BaseAdapter;
.source "AuthorsListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;,
        Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private checkboxChangeListener:Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;

.field private contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation
.end field

.field private currentActionType:I

.field private inflater:Landroid/view/LayoutInflater;

.field private isSelectionMode:Z

.field private numberOfVerticalElements:I

.field private selectableItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation
.end field

.field private selectedAuthors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;",
            "Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;",
            "I)V"
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectedAuthors:Ljava/util/List;

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->isSelectionMode:Z

    .line 81
    iput v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->currentActionType:I

    const/4 v0, 0x1

    .line 82
    iput v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->numberOfVerticalElements:I

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    .line 86
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->contentList:Ljava/util/List;

    .line 87
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->activity:Landroid/app/Activity;

    const-string p2, "layout_inflater"

    .line 88
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 89
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->checkboxChangeListener:Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;

    .line 90
    iput p4, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->numberOfVerticalElements:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectedAuthors:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->checkboxChangeListener:Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->isSelectionMode:Z

    return p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Landroid/app/Activity;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method private updateSelectableAuthors()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 226
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 227
    iget v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->currentActionType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 228
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 229
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasDownloadableDeliverables()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 230
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 234
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 235
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasUploadableDeliverables()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 236
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 240
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public deselectAllCheckboxes(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 251
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p1, 0x0

    .line 252
    iput-boolean p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->isSelectionMode:Z

    .line 253
    iput p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->currentActionType:I

    .line 255
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectedAuthors:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 256
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public enableSelectMode(I)V
    .locals 1

    const/4 v0, 0x1

    .line 260
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->isSelectionMode:Z

    .line 261
    iput p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->currentActionType:I

    .line 262
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->updateSelectableAuthors()Ljava/util/List;

    .line 263
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public getContentList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->contentList:Ljava/util/List;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->contentList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 100
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 111
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 112
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->contentList:Ljava/util/List;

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

.method public getSelectedItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 220
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectedAuthors:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    const/4 p3, 0x0

    if-nez p2, :cond_0

    .line 135
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0b0037

    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 136
    new-instance v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;

    invoke-direct {v0, p3}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;)V

    const v1, 0x7f080107

    .line 138
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->firstText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080108

    .line 140
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->secondText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f080109

    .line 141
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    const v1, 0x7f08010a

    .line 142
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->iconArrow:Landroid/view/View;

    .line 143
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 145
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;

    .line 147
    :goto_0
    iget v1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->numberOfVerticalElements:I

    invoke-static {p1, p2, v1}, Lde/telekom/epub/utils/Utils;->adjustListElement(ILandroid/view/View;I)V

    .line 148
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz p1, :cond_7

    .line 150
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->firstText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getNameSortable()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->secondText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getNumberOfDocuments()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "(%d)"

    invoke-static {v2, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    iget-boolean v1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->isSelectionMode:Z

    const/16 v2, 0x8

    if-eqz v1, :cond_2

    .line 154
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 155
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v6}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 156
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->iconArrow:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 157
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    iget-object v2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectedAuthors:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 158
    iget v1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->currentActionType:I

    if-ne v1, v3, :cond_1

    .line 159
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasDownloadableDeliverables()Z

    move-result v1

    :goto_1
    xor-int/2addr v1, v3

    goto :goto_2

    :cond_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 161
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->hasUploadableDeliverables()Z

    move-result v1

    goto :goto_1

    .line 164
    :cond_2
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 165
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->iconArrow:Landroid/view/View;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    const/4 v1, 0x0

    .line 167
    :goto_2
    iget-boolean v2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->isSelectionMode:Z

    if-eqz v2, :cond_4

    if-nez v1, :cond_4

    .line 168
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    new-instance v3, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;

    invoke-direct {v3, p0, p3}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;-><init>(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;)V

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    goto :goto_3

    .line 170
    :cond_4
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v2, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :goto_3
    if-eqz v1, :cond_5

    .line 175
    iget-object p1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    const/4 p3, 0x4

    invoke-virtual {p1, p3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 176
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->setAlphaForDisabledItems(Landroid/view/View;)V

    goto :goto_4

    .line 180
    :cond_5
    iget-boolean p3, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->isSelectionMode:Z

    if-eqz p3, :cond_6

    iget-object p3, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {p3, v6}, Landroid/widget/CheckBox;->setVisibility(I)V

    :cond_6
    const/high16 p3, 0x3f800000    # 1.0f

    .line 181
    invoke-static {p2, p3}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 182
    new-instance p3, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;

    invoke-direct {p3, p0, p1, v0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;Lde/telekom/epub/business/beans/BeanAuthor;Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 205
    :cond_7
    iget-object p1, v0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$ViewHolder;->firstText:Lde/telekom/epub/ui/views/TelekomTextView;

    const-string p3, ""

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_4
    return-object p2
.end method

.method public selectAllItems()V
    .locals 2

    .line 244
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectedAuthors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectedAuthors:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->selectableItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 246
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;)V"
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->contentList:Ljava/util/List;

    .line 212
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->notifyDataSetChanged()V

    return-void
.end method
