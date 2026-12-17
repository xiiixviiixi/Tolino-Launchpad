.class Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;
.super Landroid/widget/BaseAdapter;
.source "DictionarySelectionDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DictionaryConfigurationAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;
    }
.end annotation


# instance fields
.field private final dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

.field private final installedDicts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private isTranslationLookup:Z

.field private final layoutInflater:Landroid/view/LayoutInflater;

.field private linkDictionaryAdministration:Z

.field private selectedItem:I

.field final synthetic this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;Ljava/util/List;Lde/telekom/epub/ui/menu/handler/DictionaryManager;Lde/telekom/epub/business/beans/BeanDictionaryInfo;ZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;",
            "Lde/telekom/epub/ui/menu/handler/DictionaryManager;",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            "ZZ)V"
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 121
    iput v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    const/4 v1, 0x1

    .line 122
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->isTranslationLookup:Z

    .line 123
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->linkDictionaryAdministration:Z

    .line 129
    iput-boolean p6, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->linkDictionaryAdministration:Z

    .line 130
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    .line 131
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->layoutInflater:Landroid/view/LayoutInflater;

    .line 132
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 133
    iput-boolean p5, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->isTranslationLookup:Z

    .line 134
    invoke-direct {p0, p4}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->setInitialSelection(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)I
    .locals 0

    .line 75
    iget p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;
    .locals 0

    .line 75
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)Z
    .locals 0

    .line 75
    iget-boolean p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->isTranslationLookup:Z

    return p0
.end method

.method private initSwapLanguageButton(ILandroid/view/View;Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;)V
    .locals 1

    const v0, 0x7f0806ba

    .line 261
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 263
    iget v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    .line 264
    invoke-virtual {p2, p1}, Landroid/view/View;->setSelected(Z)V

    const p1, 0x7f070078

    .line 265
    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 267
    invoke-virtual {p2, p1}, Landroid/view/View;->setSelected(Z)V

    const p1, 0x7f0701ae

    .line 268
    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 270
    :goto_0
    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setInitialSelection(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V
    .locals 3

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 140
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 141
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 142
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 143
    iput v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    .line 144
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v1, v0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 154
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->linkDictionaryAdministration:Z

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0

    .line 157
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 1

    .line 164
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 165
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 75
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->getItem(I)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getSelectedItem()Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 2

    .line 178
    iget v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    if-nez p2, :cond_0

    .line 188
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->layoutInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0b014e

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    :cond_0
    const p3, 0x7f0806b5

    .line 193
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f0806b8

    .line 196
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 198
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eq p1, v1, :cond_3

    .line 199
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 200
    iget v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    const/4 v1, 0x1

    if-ne v0, p1, :cond_1

    .line 201
    invoke-virtual {p3, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    goto :goto_0

    .line 203
    :cond_1
    invoke-virtual {p3, v3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 205
    :goto_0
    invoke-virtual {p3, v3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setVisibility(I)V

    .line 206
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->getItem(I)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    .line 207
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 209
    iget-boolean v4, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->isTranslationLookup:Z

    if-eqz v4, :cond_2

    const p3, 0x7f0806bb

    .line 211
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TableLayout;

    const v4, 0x7f0806b4

    .line 213
    invoke-virtual {p3, v4}, Landroid/widget/TableLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 214
    invoke-virtual {v4, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    invoke-virtual {v4}, Lde/telekom/epub/ui/views/TelekomTextView;->requestLayout()V

    .line 216
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 217
    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f0806b9

    .line 219
    invoke-virtual {p3, v2}, Landroid/widget/TableLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 220
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;

    invoke-direct {v0, p0, p1, v4, v2}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;ILde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    .line 224
    invoke-direct {p0, p1, p3, v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->initSwapLanguageButton(ILandroid/view/View;Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;)V

    .line 226
    invoke-virtual {p3, v3}, Landroid/widget/TableLayout;->setVisibility(I)V

    goto :goto_1

    .line 228
    :cond_2
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;I)V

    .line 229
    invoke-virtual {p3, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    const p3, 0x7f0806b6

    .line 232
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/LinearLayout;

    .line 233
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->linkDictionaryAdministration:Z

    if-eqz v0, :cond_4

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->installedDicts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    if-ne p1, v0, :cond_4

    const p1, 0x7f070076

    .line 236
    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_2

    .line 240
    :cond_3
    invoke-virtual {p3, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setVisibility(I)V

    const p1, 0x7f0806b7

    .line 242
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 244
    new-instance p3, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$1;

    invoke-direct {p3, p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$1;-><init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)V

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_4
    :goto_2
    return-object p2
.end method

.method public setSelectedItem(I)V
    .locals 0

    .line 275
    iput p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->selectedItem:I

    return-void
.end method
