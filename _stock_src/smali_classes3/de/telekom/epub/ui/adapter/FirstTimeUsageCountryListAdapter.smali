.class public Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;
.super Landroid/widget/BaseAdapter;
.source "FirstTimeUsageCountryListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private final inflater:Landroid/view/LayoutInflater;

.field private optionsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCountryFtu;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCountryFtu;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 37
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    if-eqz p2, :cond_0

    .line 39
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->optionsList:Ljava/util/List;

    goto :goto_0

    .line 41
    :cond_0
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->optionsList:Ljava/util/List;

    :goto_0
    const-string p2, "layout_inflater"

    .line 43
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 51
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->optionsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 59
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->optionsList:Ljava/util/List;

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

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 79
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanCountryFtu;

    if-nez p2, :cond_0

    .line 82
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->inflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0b00b3

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 84
    new-instance p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter$ViewHolder;

    invoke-direct {p3, v0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter$1;)V

    const v0, 0x7f080305

    .line 86
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    .line 87
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 89
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter$ViewHolder;

    .line 92
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCountryFtu;->getLanguageCode()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "-"

    .line 94
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x0

    .line 96
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v0, "en"

    .line 101
    :cond_2
    :goto_1
    new-instance v1, Ljava/util/Locale;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCountryFtu;->getCountryCode()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayCountry()Ljava/lang/String;

    move-result-object p1

    .line 103
    iget-object p3, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setOptionsList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCountryFtu;",
            ">;)V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->optionsList:Ljava/util/List;

    .line 109
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->notifyDataSetChanged()V

    return-void
.end method
