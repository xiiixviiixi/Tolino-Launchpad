.class public Lde/telekom/epub/ui/adapter/CollectionsListAdapter;
.super Landroid/widget/BaseAdapter;
.source "CollectionsListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;,
        Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;
    }
.end annotation


# instance fields
.field private final checkedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private final collectionFamilyNameLocalized:Ljava/lang/String;

.field private final collectionFinishedNameLocalized:Ljava/lang/String;

.field private collectionSelectionListener:Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;

.field private collectionsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation
.end field

.field private controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

.field private final inflater:Landroid/view/LayoutInflater;

.field private numberOfListElements:I

.field private numberOfSelectableItems:I

.field private onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

.field private pkDeliverable:J

.field private selectedCollections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentViewCollections;Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;",
            "Lde/telekom/epub/ui/controller/ControllerContentViewCollections;",
            "Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;",
            "I)V"
        }
    .end annotation

    .line 117
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    const-wide/16 v0, -0x1

    .line 100
    iput-wide v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->pkDeliverable:J

    const/4 v0, -0x1

    .line 104
    iput v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->numberOfSelectableItems:I

    .line 118
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-nez p2, :cond_0

    .line 120
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 122
    :cond_0
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionsList:Ljava/util/List;

    const-string p2, "layout_inflater"

    .line 123
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 124
    new-instance p2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;-><init>(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;Lde/telekom/epub/ui/adapter/CollectionsListAdapter$1;)V

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->checkedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 125
    invoke-static {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFinishedReadings(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionFinishedNameLocalized:Ljava/lang/String;

    .line 126
    invoke-static {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFamily(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionFamilyNameLocalized:Ljava/lang/String;

    .line 127
    iput-object p4, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionSelectionListener:Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;

    .line 128
    iput p5, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->numberOfListElements:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Ljava/util/List;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionSelectionListener:Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;Lde/telekom/epub/business/beans/BeanCollections;)Z
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->isSelected(Lde/telekom/epub/business/beans/BeanCollections;)Z

    move-result p0

    return p0
.end method

.method private isSelected(Lde/telekom/epub/business/beans/BeanCollections;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 302
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 303
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method


# virtual methods
.method public areAllItemsSelected()Z
    .locals 2

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->numberOfSelectableItems:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public deselectAllItems()V
    .locals 1

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 172
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionsList:Ljava/util/List;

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

.method public getSelectedCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    return-object v0
.end method

.method public getSelectedItemCount()I
    .locals 1

    .line 193
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    .line 202
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanCollections;

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 205
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0b004b

    invoke-virtual {p2, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 207
    new-instance v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;

    invoke-direct {v2, v1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/CollectionsListAdapter$1;)V

    const v3, 0x7f080188

    .line 208
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v3, 0x7f080189

    .line 209
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->headline:Landroid/widget/TextView;

    const v3, 0x7f08018b

    .line 210
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->subline:Landroid/widget/TextView;

    const v3, 0x7f080187

    .line 211
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    const v3, 0x7f08018a

    .line 212
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->image:Landroid/widget/TextView;

    .line 213
    invoke-virtual {p2, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 215
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;

    .line 217
    :goto_0
    iget v3, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->numberOfListElements:I

    invoke-static {p1, p2, v3}, Lde/telekom/epub/utils/Utils;->adjustListElement(ILandroid/view/View;I)V

    const-string p1, ""

    if-eqz v0, :cond_8

    .line 221
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object p1

    .line 222
    iget-wide v3, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->pkDeliverable:J

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_2

    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v3

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v4

    iget-wide v6, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->pkDeliverable:J

    invoke-virtual {v3, v4, v5, v6, v7}, Lde/telekom/epub/persistence/db/DbHelper;->isDeliverableAlreadyInCollection(JJ)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 223
    :cond_1
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->headline:Landroid/widget/TextView;

    const v4, -0x777778

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->image:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 227
    :cond_2
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v3

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    .line 228
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionFinishedNameLocalized:Ljava/lang/String;

    .line 229
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v6, 0x7f070124

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundResource(I)V

    .line 230
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 231
    :cond_3
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 232
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionFamilyNameLocalized:Ljava/lang/String;

    .line 233
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v6, 0x7f0700e0

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundResource(I)V

    .line 234
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 236
    :cond_4
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 238
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "("

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getItemCount()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 240
    iget-object v6, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 241
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->isSelected(Lde/telekom/epub/business/beans/BeanCollections;)Z

    move-result v6

    .line 242
    iget-object v7, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v7, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 243
    iget-object v6, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v6, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 244
    iget-object v6, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v6, v0}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 245
    iget-object v6, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->image:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 247
    iget-object v4, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    invoke-virtual {v4, p2, v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->disableViewForSelection(Landroid/view/View;Lde/telekom/epub/business/beans/BeanCollections;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 249
    iget-object v4, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v4, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 251
    iget-object v1, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    const/4 v4, 0x4

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_2

    .line 253
    :cond_5
    iget-object v1, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    iget-object v4, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->checkedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 255
    iget-object v1, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_2

    :cond_6
    const/high16 v1, 0x3f800000    # 1.0f

    .line 258
    invoke-static {p2, v1}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 259
    iget-object v1, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 260
    iget-object v1, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->image:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 264
    :goto_2
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isPickMode()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 265
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->setAlphaForDisabledItems(Landroid/view/View;)V

    .line 268
    :cond_7
    new-instance v1, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$1;

    invoke-direct {v1, p0, p3, v0, v2}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanCollections;Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    :cond_8
    move-object v3, p1

    .line 295
    :goto_3
    iget-object p3, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->headline:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 296
    iget-object p1, v2, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;->subline:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public selectAllItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setNumberOfSelectableItems(I)V
    .locals 0

    .line 352
    iput p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->numberOfSelectableItems:I

    return-void
.end method

.method public setOnCheckboxesChangeListener(Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

    return-void
.end method

.method public setPkDeliverable(J)V
    .locals 0

    .line 333
    iput-wide p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->pkDeliverable:J

    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 345
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 347
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->collectionsList:Ljava/util/List;

    .line 348
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->notifyDataSetChanged()V

    return-void
.end method
