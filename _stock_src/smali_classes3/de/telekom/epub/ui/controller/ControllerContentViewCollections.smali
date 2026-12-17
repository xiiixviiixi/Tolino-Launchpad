.class public Lde/telekom/epub/ui/controller/ControllerContentViewCollections;
.super Ljava/lang/Object;
.source "ControllerContentViewCollections.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;
    }
.end annotation


# instance fields
.field private basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field private collections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation
.end field

.field private collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

.field private collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

.field private currentActionType:I

.field private currentViewMode:I

.field private isPickMode:Z

.field private isSelectionMode:Z

.field private selectalbeCollections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;IZLde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;I)V
    .locals 7

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentActionType:I

    .line 32
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode:Z

    const/4 v1, 0x0

    .line 33
    iput-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->selectalbeCollections:Ljava/util/List;

    .line 34
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isPickMode:Z

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    .line 42
    new-instance v0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    move-object v1, v0

    move-object v2, p1

    move-object v4, p0

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentViewCollections;Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    .line 43
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->setOnCheckboxesChangeListener(Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;)V

    .line 44
    new-instance p5, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    invoke-direct {p5, p1, v0, p0, p4}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentViewCollections;Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;)V

    iput-object p5, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    .line 45
    invoke-virtual {p5, p0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->setOnCheckboxesChangeListener(Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;)V

    .line 46
    iput p2, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    .line 47
    iput-boolean p3, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isPickMode:Z

    return-void
.end method

.method private getSelectableCollections()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 132
    iget v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentActionType:I

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_0

    .line 133
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 134
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 135
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    .line 136
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 137
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    :cond_0
    if-ne v1, v2, :cond_2

    .line 141
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;

    .line 142
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->hasDownloadableDeliverables()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 143
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    .line 147
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;

    .line 148
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->hasUploadableDeliverables()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 149
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 153
    :cond_4
    :goto_2
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->removeFamilyCollectionSelection(Ljava/util/List;)V

    return-object v0
.end method

.method private removeFamilyCollectionSelection(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    .line 159
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;

    .line 160
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    if-eq v1, v3, :cond_2

    .line 167
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 168
    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_2
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 1

    const/4 v0, 0x0

    .line 245
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    .line 246
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    .line 247
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    .line 248
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

    return-void
.end method

.method public deselectAllItems(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 216
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode:Z

    .line 217
    iput p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentActionType:I

    .line 219
    :cond_0
    iget p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 220
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->deselectAllItems()V

    .line 221
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 223
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->deselectAllItems()V

    .line 224
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->notifyDataSetChanged()V

    :goto_0
    return-void
.end method

.method public disableViewForSelection(Landroid/view/View;Lde/telekom/epub/business/beans/BeanCollections;)Z
    .locals 2

    .line 174
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isActionTypeDeletion()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 175
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isActionTypeDownload()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanCollections;->hasDownloadableDeliverables()Z

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    .line 179
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isActionTypeUpload()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 180
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanCollections;->hasUploadableDeliverables()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 185
    :goto_1
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_2

    :cond_2
    move v1, v0

    :goto_2
    if-eqz v1, :cond_3

    .line 189
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->setAlphaForDisabledItems(Landroid/view/View;)V

    goto :goto_3

    :cond_3
    const/high16 p2, 0x3f800000    # 1.0f

    .line 191
    invoke-static {p1, p2}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    :goto_3
    return v1
.end method

.method public enableSelectMode(I)V
    .locals 2

    .line 113
    iput p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentActionType:I

    const/4 p1, 0x1

    .line 114
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode:Z

    .line 115
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->getSelectableCollections()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->selectalbeCollections:Ljava/util/List;

    .line 116
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 117
    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->setNumberOfSelectableItems(I)V

    .line 119
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 121
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->setNumberOfSelectableItems(I)V

    .line 122
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->notifyDataSetChanged()V

    :goto_0
    return-void
.end method

.method public getContentList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    return-object v0
.end method

.method public getCurrentViewMode()I
    .locals 1

    .line 74
    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    return v0
.end method

.method public getGridAdapter()Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;
    .locals 1

    .line 91
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    return-object v0
.end method

.method public getItem(I)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 2

    .line 61
    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanCollections;

    goto :goto_0

    .line 64
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanCollections;

    :goto_0
    return-object p1
.end method

.method public getListAdapter()Lde/telekom/epub/ui/adapter/CollectionsListAdapter;
    .locals 1

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    return-object v0
.end method

.method public getSelectedItems()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 207
    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 208
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->getSelectedCollections()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 210
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->getSelectedCollections()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isActionTypeDeletion()Z
    .locals 2

    .line 252
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentActionType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActionTypeDownload()Z
    .locals 2

    .line 256
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentActionType:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isActionTypeUpload()Z
    .locals 2

    .line 260
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentActionType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPickMode()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isPickMode:Z

    return v0
.end method

.method public isSelectionMode()Z
    .locals 1

    .line 229
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode:Z

    return v0
.end method

.method public markCollectionsAlreadyContainingDeliverable(J)V
    .locals 1

    .line 238
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->setPkDeliverable(J)V

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->setPkDeliverable(J)V

    return-void
.end method

.method public onCheckChanged(Z)V
    .locals 1

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->checkSelectAllCheckBox(Z)V

    .line 109
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->basicContentActivity:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->setReadyButtonEnableState()V

    return-void
.end method

.method public selectAllItems()V
    .locals 2

    .line 197
    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->selectalbeCollections:Ljava/util/List;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectAllItems(Ljava/util/List;)V

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->selectalbeCollections:Ljava/util/List;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->selectAllItems(Ljava/util/List;)V

    .line 202
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->notifyDataSetChanged()V

    :goto_0
    return-void
.end method

.method public setCurrentViewMode(I)V
    .locals 0

    .line 70
    iput p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->currentViewMode:I

    return-void
.end method

.method public updateCollectionsView(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 79
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 81
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collections:Ljava/util/List;

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsListAdapter:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->updateContentList(Ljava/util/List;)V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->collectionsGridAdapter:Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->updateContentList(Ljava/util/List;)V

    return-void
.end method
