.class public Lde/telekom/epub/ui/dialog/ContentViewModeDialog;
.super Landroid/app/Dialog;
.source "ContentViewModeDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;,
        Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeShowFinishedReadingsListener;,
        Lde/telekom/epub/ui/dialog/ContentViewModeDialog$OnSortationChangedListener;,
        Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;
    }
.end annotation


# instance fields
.field private final changeContentViewModeListener:Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;

.field private enableOptionToHideFinishedReadings:Z

.field private hideSortingOptionAmountOfItems:Z

.field private hideSortingOptionByAuthor:Z

.field private okButton:Landroid/widget/Button;

.field private final oldOrderBy:Lde/telekom/epub/utils/OrderBy;

.field private final oldViewMode:I

.field private showFinishedReadings:Z

.field private showFinishedReadingsSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private sortByAmountOfItemsMenuButton:Landroid/widget/RadioButton;

.field private sortByAuthorMenuButton:Landroid/widget/RadioButton;

.field private sortByRecentOrderMenuButton:Landroid/widget/RadioButton;

.field private sortByTitleMenuButton:Landroid/widget/RadioButton;

.field private viewModeGrid:Landroid/widget/RadioButton;

.field private viewModeList:Landroid/widget/RadioButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/utils/OrderBy;ILde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;)V
    .locals 2

    const v0, 0x7f0f01a0

    .line 102
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->enableOptionToHideFinishedReadings:Z

    .line 88
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->showFinishedReadings:Z

    .line 89
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->hideSortingOptionByAuthor:Z

    const/4 v1, 0x1

    .line 90
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->hideSortingOptionAmountOfItems:Z

    .line 103
    iput-object p4, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->changeContentViewModeListener:Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;

    .line 104
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->oldOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 105
    iput p3, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->oldViewMode:I

    .line 106
    instance-of p2, p1, Lde/telekom/epub/ui/activities/AuthorContentActivity;

    if-eqz p2, :cond_0

    .line 107
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->hideSortingOptionByAuthor:Z

    goto :goto_0

    .line 108
    :cond_0
    instance-of p1, p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    if-eqz p1, :cond_1

    .line 109
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->hideSortingOptionByAuthor:Z

    .line 110
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->hideSortingOptionAmountOfItems:Z

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->changeContentViewModeListener:Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Landroid/widget/Button;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->okButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/utils/OrderBy;
    .locals 0

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->getOrderBy()Lde/telekom/epub/utils/OrderBy;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)I
    .locals 0

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->getViewMode()I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Z
    .locals 0

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->getShowFinishedReadings()Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/ui/views/TelekomSwitchButton;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->showFinishedReadingsSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-object p0
.end method

.method private activateSortButton(Lde/telekom/epub/utils/OrderBy;)V
    .locals 2

    .line 127
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 128
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAuthorMenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_3

    .line 129
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 131
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    if-ne p1, v0, :cond_1

    .line 132
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByRecentOrderMenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_3

    .line 133
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 135
    :cond_1
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne p1, v0, :cond_2

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByTitleMenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_3

    .line 137
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 139
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AMOUNT_OF_ITEMS:Lde/telekom/epub/utils/OrderBy;

    if-ne p1, v0, :cond_3

    .line 140
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAmountOfItemsMenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_3

    .line 141
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method private activateViewModeButton(I)V
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 149
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->viewModeList:Landroid/widget/RadioButton;

    if-eqz p1, :cond_1

    .line 150
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 153
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->viewModeGrid:Landroid/widget/RadioButton;

    if-eqz p1, :cond_1

    .line 154
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method private getOrderBy()Lde/telekom/epub/utils/OrderBy;
    .locals 1

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAuthorMenuButton:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 162
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    return-object v0

    .line 163
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByRecentOrderMenuButton:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 164
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    return-object v0

    .line 165
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAmountOfItemsMenuButton:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 166
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AMOUNT_OF_ITEMS:Lde/telekom/epub/utils/OrderBy;

    return-object v0

    .line 168
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    return-object v0
.end method

.method private getShowFinishedReadings()Z
    .locals 1

    .line 174
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->enableOptionToHideFinishedReadings:Z

    if-eqz v0, :cond_0

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->showFinishedReadingsSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->isChecked()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getViewMode()I
    .locals 1

    .line 182
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->viewModeList:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x2

    return v0
.end method

.method private initCommonViews()V
    .locals 2

    const v0, 0x7f080268

    .line 190
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->viewModeGrid:Landroid/widget/RadioButton;

    const v0, 0x7f080269

    .line 192
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->viewModeList:Landroid/widget/RadioButton;

    const v0, 0x7f080266

    .line 195
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByRecentOrderMenuButton:Landroid/widget/RadioButton;

    const v0, 0x7f080267

    .line 197
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByTitleMenuButton:Landroid/widget/RadioButton;

    const v0, 0x7f080264

    .line 199
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAuthorMenuButton:Landroid/widget/RadioButton;

    const v0, 0x7f080262

    .line 201
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAmountOfItemsMenuButton:Landroid/widget/RadioButton;

    .line 203
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->enableOptionToHideFinishedReadings:Z

    if-eqz v0, :cond_0

    const v0, 0x7f08025e

    .line 204
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->showFinishedReadingsSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 205
    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->showFinishedReadings:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    const v0, 0x7f08025f

    .line 206
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080260

    .line 208
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;-><init>(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$DialogButtonClickListener;-><init>(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;)V

    const v1, 0x7f08025d

    .line 217
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->okButton:Landroid/widget/Button;

    .line 218
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f08025c

    .line 219
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080261

    .line 220
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public enableOptionToHideFinishedReadings(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 121
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->enableOptionToHideFinishedReadings:Z

    .line 122
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->showFinishedReadings:Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 229
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 230
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x100

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0b007d

    .line 231
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->setContentView(I)V

    .line 232
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->initCommonViews()V

    .line 233
    iget-boolean p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->hideSortingOptionByAuthor:Z

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    const p1, 0x7f080265

    .line 234
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 235
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAuthorMenuButton:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setVisibility(I)V

    .line 237
    :cond_0
    iget-boolean p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->hideSortingOptionAmountOfItems:Z

    if-eqz p1, :cond_1

    const p1, 0x7f080263

    .line 238
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 239
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->sortByAmountOfItemsMenuButton:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setVisibility(I)V

    .line 241
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->oldOrderBy:Lde/telekom/epub/utils/OrderBy;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->activateSortButton(Lde/telekom/epub/utils/OrderBy;)V

    .line 242
    iget p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->oldViewMode:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->activateViewModeButton(I)V

    return-void
.end method
