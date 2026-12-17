.class public Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;
.super Landroid/widget/BaseAdapter;
.source "FirstTimeUsageResellerListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;
    }
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final inflater:Landroid/view/LayoutInflater;

.field private optionsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;)V"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 95
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->activity:Landroid/app/Activity;

    const-string v0, "layout_inflater"

    .line 96
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->inflater:Landroid/view/LayoutInflater;

    if-eqz p2, :cond_0

    .line 98
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->optionsList:Ljava/util/List;

    goto :goto_0

    .line 100
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->optionsList:Ljava/util/List;

    :goto_0
    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;)Landroid/app/Activity;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->optionsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 119
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->optionsList:Ljava/util/List;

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
    .locals 4

    .line 141
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanResellerFtu;

    if-nez p2, :cond_0

    .line 144
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->inflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0b00b3

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 146
    new-instance p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    invoke-direct {p3, v0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$1;)V

    const v0, 0x7f080305

    .line 148
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const v0, 0x7f080304

    .line 151
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->resellerLogo:Landroid/widget/ImageView;

    .line 153
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    .line 158
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getLogoBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 159
    iget-object v0, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getLogoBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 160
    iget-object p1, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 161
    iget-object p1, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 163
    :cond_1
    iget-object v0, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v0, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 165
    iget-object v0, p3, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 167
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getLogoUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 168
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 169
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->isBitmapRequested()Z

    move-result v1

    if-nez v1, :cond_2

    .line 170
    new-instance v1, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;

    invoke-direct {v1, p0, p3, p1}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;-><init>(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanResellerFtu;)V

    invoke-static {v1, v0}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    :cond_2
    :goto_1
    return-object p2
.end method

.method public setOptionsList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;)V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->optionsList:Ljava/util/List;

    .line 179
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->notifyDataSetChanged()V

    return-void
.end method
