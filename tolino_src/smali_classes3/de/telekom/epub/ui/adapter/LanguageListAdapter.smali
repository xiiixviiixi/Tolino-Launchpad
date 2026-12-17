.class public Lde/telekom/epub/ui/adapter/LanguageListAdapter;
.super Landroid/widget/BaseAdapter;
.source "LanguageListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private final inflater:Landroid/view/LayoutInflater;

.field private isFirstTimeUsageLayout:Z

.field private final languageList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation
.end field

.field private numberOfListElements:I

.field private selectedLanguage:Ljava/util/Locale;


# direct methods
.method public constructor <init>(Landroid/app/Activity;I)V
    .locals 4

    .line 51
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->isFirstTimeUsageLayout:Z

    .line 52
    instance-of v1, p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 53
    iput-boolean v2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->isFirstTimeUsageLayout:Z

    .line 55
    :cond_0
    iput p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->numberOfListElements:I

    .line 56
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    const-string v1, "en"

    const-string v3, ""

    .line 57
    invoke-static {v1, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 58
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    const-string v0, "de"

    invoke-static {v0, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    invoke-interface {p2, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 59
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    const/4 v0, 0x2

    const-string v1, "es"

    invoke-static {v1, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 60
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    const/4 v0, 0x3

    const-string v1, "fr"

    invoke-static {v1, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 61
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    const/4 v0, 0x4

    const-string v1, "it"

    invoke-static {v1, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 62
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    const/4 v0, 0x5

    const-string v1, "nl"

    invoke-static {v1, v3}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    const-string p2, "layout_inflater"

    .line 64
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 65
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->selectedLanguage:Ljava/util/Locale;

    .line 67
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 68
    const-class p1, Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    .line 69
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Locale;

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLanguage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCountry: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getIso3Country: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Country()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getIso3Language: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "displayCountry: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v0}, Ljava/util/Locale;->getDisplayCountry(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "toString: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "-----------------------------------"

    .line 76
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/adapter/LanguageListAdapter;Ljava/util/Locale;)Ljava/util/Locale;
    .locals 0

    .line 28
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->selectedLanguage:Ljava/util/Locale;

    return-object p1
.end method

.method private capitalizeFirstLetter(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;
    .locals 3

    .line 82
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 85
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getFirstTimeUsageView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 97
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Locale;

    if-nez p2, :cond_0

    .line 100
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->inflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0b00b3

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 102
    new-instance p3, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;

    invoke-direct {p3, v0}, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;)V

    const v0, 0x7f080305

    .line 104
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    .line 105
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;

    .line 110
    :goto_0
    iget-object p3, p3, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getLanguageName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method private getLanguageName(Ljava/util/Locale;)Ljava/lang/String;
    .locals 3

    .line 141
    invoke-virtual {p1, p1}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-virtual {p1, p1}, Ljava/util/Locale;->getDisplayCountry(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 143
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 146
    :cond_0
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->capitalizeFirstLetter(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 119
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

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

.method public getPositionOfSelectedElement()I
    .locals 4

    .line 151
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 152
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 153
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->selectedLanguage:Ljava/util/Locale;

    iget-object v3, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->languageList:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v1, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method public getSelectedItem()Ljava/util/Locale;
    .locals 1

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->selectedLanguage:Ljava/util/Locale;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 171
    const-class v0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    sget-boolean v1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getView("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    :cond_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->isFirstTimeUsageLayout:Z

    if-eqz v1, :cond_1

    .line 173
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getFirstTimeUsageView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 176
    :cond_1
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Locale;

    if-nez p2, :cond_2

    .line 179
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0b0123

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 181
    new-instance v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;)V

    const v2, 0x7f0805b3

    .line 183
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const v2, 0x7f0805b2

    .line 185
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CompoundButton;

    iput-object v2, v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->checkbox:Landroid/widget/CompoundButton;

    .line 187
    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 189
    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;

    .line 191
    :goto_0
    iget v2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->numberOfListElements:I

    invoke-static {p1, p2, v2}, Lde/telekom/epub/utils/Utils;->adjustListElement(ILandroid/view/View;I)V

    const/4 p1, 0x0

    .line 194
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->selectedLanguage:Ljava/util/Locale;

    if-eqz v2, :cond_3

    invoke-virtual {v2, p3}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 p1, 0x1

    .line 197
    :cond_3
    iget-object v2, v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->checkbox:Landroid/widget/CompoundButton;

    invoke-virtual {v2, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 198
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "language="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", isSelected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " isChecked():"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->checkbox:Landroid/widget/CompoundButton;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :cond_4
    iget-object p1, v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->checkbox:Landroid/widget/CompoundButton;

    new-instance v0, Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;

    invoke-direct {v0, p0, p3}, Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/LanguageListAdapter;Ljava/util/Locale;)V

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 209
    iget-object p1, v1, Lde/telekom/epub/ui/adapter/LanguageListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-direct {p0, p3}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getLanguageName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setSelectedLanguage(Ljava/util/Locale;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->selectedLanguage:Ljava/util/Locale;

    .line 215
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->notifyDataSetChanged()V

    return-void
.end method
