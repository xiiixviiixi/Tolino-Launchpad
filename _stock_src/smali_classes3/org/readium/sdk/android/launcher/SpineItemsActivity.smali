.class public Lorg/readium/sdk/android/launcher/SpineItemsActivity;
.super Landroid/app/Activity;
.source "SpineItemsActivity.java"


# static fields
.field protected static final TAG:Ljava/lang/String; = "SpineItemsActivity"


# instance fields
.field private back:Landroid/widget/Button;

.field private containerId:J

.field private context:Landroid/content/Context;

.field private pckg:Lorg/readium/sdk/android/Package;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/android/launcher/SpineItemsActivity;)Landroid/content/Context;
    .locals 0

    .line 47
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lorg/readium/sdk/android/launcher/SpineItemsActivity;)J
    .locals 2

    .line 47
    iget-wide v0, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->containerId:J

    return-wide v0
.end method

.method private initListener()V
    .locals 2

    .line 120
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->back:Landroid/widget/Button;

    new-instance v1, Lorg/readium/sdk/android/launcher/SpineItemsActivity$2;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/SpineItemsActivity$2;-><init>(Lorg/readium/sdk/android/launcher/SpineItemsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setListViewContent(Landroid/widget/ListView;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ListView;",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/SpineItem;",
            ">;)V"
        }
    .end annotation

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 92
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/readium/sdk/android/SpineItem;

    .line 93
    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 95
    :cond_0
    new-instance v1, Lorg/readium/sdk/android/launcher/BookListAdapter;

    invoke-direct {v1, p0, v0}, Lorg/readium/sdk/android/launcher/BookListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 96
    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 97
    new-instance v1, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;

    invoke-direct {v1, p0, v0, p2}, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;-><init>(Lorg/readium/sdk/android/launcher/SpineItemsActivity;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 57
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->spine_items:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->setContentView(I)V

    .line 60
    iput-object p0, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->context:Landroid/content/Context;

    .line 61
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->backToBookView1:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->back:Landroid/widget/Button;

    .line 62
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 63
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    if-ne v0, v1, :cond_1

    .line 64
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v0, "bookname"

    .line 66
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 67
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->back:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "container_id"

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->containerId:J

    .line 69
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object p1

    iget-wide v0, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->containerId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/readium/sdk/android/launcher/ContainerHolder;->get(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;

    move-result-object p1

    if-nez p1, :cond_0

    .line 71
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->finish()V

    return-void

    .line 74
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Container;->getDefaultPackage()Lorg/readium/sdk/android/Package;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->pckg:Lorg/readium/sdk/android/Package;

    .line 78
    :cond_1
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->spineItems:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 81
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->pckg:Lorg/readium/sdk/android/Package;

    if-eqz v1, :cond_2

    .line 82
    invoke-virtual {v1}, Lorg/readium/sdk/android/Package;->getSpineItems()Ljava/util/List;

    move-result-object v0

    .line 85
    :cond_2
    invoke-direct {p0, p1, v0}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->setListViewContent(Landroid/widget/ListView;Ljava/util/List;)V

    .line 87
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->initListener()V

    return-void
.end method
