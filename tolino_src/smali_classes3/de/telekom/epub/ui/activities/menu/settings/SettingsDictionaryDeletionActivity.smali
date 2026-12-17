.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsDictionaryDeletionActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$SelectAllCheckedChangeListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;
    }
.end annotation


# static fields
.field private static numberOfListElements:I


# instance fields
.field private dictionariesDeleted:Z

.field private dictionaryListAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

.field private dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

.field private directSelection:Z

.field private menuButtonBack:Landroid/view/View;

.field private menuButtonDelete:Landroid/widget/Button;

.field private selectAllCheckBox:Landroid/widget/CheckBox;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 128
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionariesDeleted:Z

    const/4 v0, 0x1

    .line 129
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->directSelection:Z

    const/4 v0, 0x0

    .line 135
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
    .locals 0

    .line 33
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryListAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    return-object p0
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
    .locals 0

    .line 33
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryListAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    return-object p1
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionariesDeleted:Z

    return p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Z)Z
    .locals 0

    .line 33
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionariesDeleted:Z

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;
    .locals 0

    .line 33
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/menu/handler/DictionaryManager;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;
    .locals 0

    .line 33
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/widget/CheckBox;
    .locals 0

    .line 33
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->updateDeleteButton()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/widget/Button;
    .locals 0

    .line 33
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/view/View;
    .locals 0

    .line 33
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonBack:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->directSelection:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Z)Z
    .locals 0

    .line 33
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->directSelection:Z

    return p1
.end method

.method static synthetic access$900()I
    .locals 1

    .line 33
    sget v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->numberOfListElements:I

    return v0
.end method

.method private initCommonViews()V
    .locals 2

    .line 145
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->initMenuViews()V

    const v0, 0x7f0800b9

    .line 146
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e04fe

    .line 147
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 148
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ee

    .line 149
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0800ef

    .line 150
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    const v0, 0x7f0800f0

    .line 151
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    new-instance v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 158
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->initDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V

    return-void
.end method

.method private initMenuViews()V
    .locals 3

    const v0, 0x7f0800b8

    .line 185
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 187
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;)V

    const v1, 0x7f0800ba

    .line 188
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonBack:Landroid/view/View;

    const v2, 0x7f060108

    .line 189
    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 190
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonBack:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0800be

    .line 192
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    const v2, 0x7f0e008f

    .line 193
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 194
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 195
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 196
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private updateDeleteButton()V
    .locals 6

    .line 243
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryListAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->getSelectedItemCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    const v2, 0x7f0e008f

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 248
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    const v3, 0x7f0e0090

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v1

    invoke-virtual {p0, v3, v5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->menuButtonDelete:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0805ae

    return v0
.end method

.method public onCheckChanged()V
    .locals 2

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->dictionaryListAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->areAllItemsSelected()Z

    move-result v0

    .line 206
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    .line 207
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->directSelection:Z

    .line 208
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 210
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->updateDeleteButton()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 217
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 218
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f09002b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->numberOfListElements:I

    const p1, 0x7f0b011e

    .line 219
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->setContentView(I)V

    .line 220
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->initCommonViews()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
