.class public Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
.super Landroid/widget/BaseAdapter;
.source "DictionaryOverviewAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;,
        Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;,
        Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;
    }
.end annotation


# instance fields
.field private checksumOfInterruptedDownload:Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private dictionariesToDelete:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private dictionaryInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

.field private final downloadSizeString:Ljava/lang/String;

.field private final fileSizeString:Ljava/lang/String;

.field private final inflater:Landroid/view/LayoutInflater;

.field private isCheckBoxMode:Z

.field private lastModifiedOfInterruptedDownload:J

.field private numberOfListElements:I

.field private onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;ZI)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;ZI)V"
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->isCheckBoxMode:Z

    .line 87
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    if-nez p2, :cond_0

    .line 97
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    if-eqz p1, :cond_1

    .line 102
    iput-boolean p3, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->isCheckBoxMode:Z

    .line 103
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryInfos:Ljava/util/List;

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->context:Landroid/content/Context;

    const p2, 0x7f0e04f0

    .line 105
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->downloadSizeString:Ljava/lang/String;

    .line 106
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->context:Landroid/content/Context;

    const p3, 0x7f0e04f3

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->fileSizeString:Ljava/lang/String;

    .line 107
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 108
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->updateInterruptedDownloadInformation(Z)V

    .line 109
    iput p4, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->numberOfListElements:I

    return-void

    .line 100
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context can\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;ZLde/telekom/epub/ui/menu/handler/DictionaryManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;Z",
            "Lde/telekom/epub/ui/menu/handler/DictionaryManager;",
            "I)V"
        }
    .end annotation

    .line 115
    invoke-direct {p0, p1, p2, p3, p5}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;ZI)V

    .line 116
    iput-object p4, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Ljava/util/List;
    .locals 0

    .line 32
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;
    .locals 0

    .line 32
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->isCheckBoxMode:Z

    return p0
.end method

.method private getInterruptedDownloadFileSize(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)J
    .locals 2

    .line 151
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrlUpdate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 153
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v0

    .line 155
    :cond_1
    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 156
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_tmpDownload"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 159
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 160
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 161
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method private isDownloadInterrupted(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z
    .locals 5

    .line 322
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->checksumOfInterruptedDownload:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-wide v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->lastModifiedOfInterruptedDownload:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    .line 323
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModifiedUpdate()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 325
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModified()J

    move-result-wide v0

    .line 327
    :cond_0
    iget-wide v2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->lastModifiedOfInterruptedDownload:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    .line 328
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksumUpdate()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 330
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksum()Ljava/lang/String;

    move-result-object v0

    .line 332
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->checksumOfInterruptedDownload:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public areAllItemsSelected()Z
    .locals 2

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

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

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getDictionariesToDelete()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getSelectedItemCount()I
    .locals 1

    .line 183
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-nez p2, :cond_0

    .line 191
    iget-object v3, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->inflater:Landroid/view/LayoutInflater;

    const v4, 0x7f0b011d

    invoke-virtual {v3, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 192
    new-instance v4, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;

    invoke-direct {v4, v2}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;-><init>(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;)V

    const v5, 0x7f0805a1

    .line 194
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 193
    invoke-static {v4, v5}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$302(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v5, 0x7f08059f

    .line 196
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    .line 195
    invoke-static {v4, v5}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$402(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    const v5, 0x7f0805a2

    .line 199
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 198
    invoke-static {v4, v5}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$502(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v5, 0x7f0805a0

    .line 201
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 200
    invoke-static {v4, v5}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$602(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v5, 0x7f0805a3

    .line 203
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 202
    invoke-static {v4, v5}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$702(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;Landroid/view/View;)Landroid/view/View;

    .line 204
    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 206
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;

    move-object/from16 v3, p2

    .line 208
    :goto_0
    iget v5, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->numberOfListElements:I

    invoke-static {v1, v3, v5}, Lde/telekom/epub/utils/Utils;->adjustListElement(ILandroid/view/View;I)V

    .line 209
    iget-object v5, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 211
    iget-boolean v5, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->isCheckBoxMode:Z

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz v5, :cond_1

    .line 212
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/CheckBox;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 213
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/CheckBox;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 214
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/CheckBox;

    move-result-object v2

    iget-object v5, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 215
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/CheckBox;

    move-result-object v2

    new-instance v5, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;

    invoke-direct {v5, v0, v1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;-><init>(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 216
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$600(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 217
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$700(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    .line 218
    new-instance v2, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;

    invoke-direct {v2, v0, v1, v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 232
    :cond_1
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 233
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$600(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 235
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 236
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$700(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 238
    :cond_2
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$700(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    .line 242
    :goto_1
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    if-eqz v2, :cond_3

    .line 243
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$300(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    iget-object v5, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getDictionaryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 245
    :cond_3
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$300(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    :goto_2
    invoke-direct {v0, v1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->isDownloadInterrupted(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z

    move-result v2

    const-wide/16 v5, 0x0

    if-eqz v2, :cond_4

    .line 251
    invoke-direct {v0, v1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->getInterruptedDownloadFileSize(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)J

    move-result-wide v8

    goto :goto_3

    :cond_4
    move-wide v8, v5

    .line 254
    :goto_3
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v2

    const/4 v10, 0x1

    const v11, 0x7f0e04eb

    const-string v12, " "

    const/4 v13, 0x4

    if-eqz v2, :cond_a

    .line 256
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$600(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    const v14, 0x7f0e02f8

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setText(I)V

    .line 258
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    if-eqz v2, :cond_6

    .line 259
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getCompleteFilePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 260
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_5

    .line 261
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v14

    goto :goto_4

    :cond_5
    const-wide/16 v14, -0x1

    goto :goto_4

    :cond_6
    move-wide v14, v5

    :goto_4
    cmp-long v2, v14, v5

    if-lez v2, :cond_9

    .line 268
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->fileSizeString:Ljava/lang/String;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v14, v15}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    cmp-long v12, v8, v5

    if-lez v12, :cond_7

    .line 271
    iget-object v1, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 273
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v2, v10, [Ljava/lang/Object;

    .line 274
    invoke-static {v8, v9}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v7

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 276
    :cond_7
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->context:Landroid/content/Context;

    const v5, 0x7f0e04f6

    .line 278
    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 282
    :cond_8
    :goto_5
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$500(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$500(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_6

    .line 285
    :cond_9
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$500(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_6

    .line 290
    :cond_a
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$600(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    const v14, 0x7f0e02fe

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setText(I)V

    .line 291
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSizeUpdate()J

    move-result-wide v14

    const-wide/16 v16, -0x1

    cmp-long v2, v14, v16

    if-nez v2, :cond_b

    .line 293
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSize()J

    move-result-wide v14

    :cond_b
    cmp-long v1, v14, v5

    if-lez v1, :cond_e

    .line 296
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->downloadSizeString:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v14, v15}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    cmp-long v2, v8, v5

    if-lez v2, :cond_c

    .line 299
    iget-object v2, v0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 301
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v1, v10, [Ljava/lang/Object;

    .line 302
    invoke-static {v8, v9}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v1, v7

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 305
    :cond_c
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$500(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 307
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 308
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "secondLineText="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    :cond_d
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$500(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 313
    :cond_e
    invoke-static {v4}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$500(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_6
    return-object v3
.end method

.method public selectAllItems()V
    .locals 2

    .line 345
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionariesToDelete:Ljava/util/List;

    .line 346
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryInfos:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setOnCheckboxesChangeListener(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;)V
    .locals 0

    .line 356
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;

    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 368
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 370
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->dictionaryInfos:Ljava/util/List;

    .line 371
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public updateInterruptedDownloadInformation(Z)V
    .locals 2

    .line 376
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 377
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDictionaryResumeDownloadChecksum()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->checksumOfInterruptedDownload:Ljava/lang/String;

    .line 378
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDictionaryResumeDownloadLastModified()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->lastModifiedOfInterruptedDownload:J

    if-eqz p1, :cond_0

    .line 380
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
