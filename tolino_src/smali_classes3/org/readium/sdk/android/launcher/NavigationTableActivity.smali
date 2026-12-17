.class public abstract Lorg/readium/sdk/android/launcher/NavigationTableActivity;
.super Landroid/app/Activity;
.source "NavigationTableActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NavigationTableActivity"


# instance fields
.field private back:Landroid/widget/Button;

.field protected containerId:J

.field private context:Landroid/content/Context;

.field protected pckg:Lorg/readium/sdk/android/Package;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/android/launcher/NavigationTableActivity;)Landroid/content/Context;
    .locals 0

    .line 49
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->context:Landroid/content/Context;

    return-object p0
.end method

.method private flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            ">;"
        }
    .end annotation

    .line 132
    invoke-virtual {p1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/components/navigation/NavigationElement;

    .line 133
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    invoke-direct {p0, v0, p2}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;)Ljava/util/List;

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method private flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-virtual {p1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/components/navigation/NavigationElement;

    .line 124
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getChildren()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    invoke-direct {p0, v1, p2, v0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method private initListener()V
    .locals 2

    .line 140
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->back:Landroid/widget/Button;

    new-instance v1, Lorg/readium/sdk/android/launcher/NavigationTableActivity$2;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity$2;-><init>(Lorg/readium/sdk/android/launcher/NavigationTableActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected abstract getNavigationTable()Lorg/readium/sdk/android/components/navigation/NavigationTable;
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 59
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 60
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->table_of_contents:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->setContentView(I)V

    .line 62
    iput-object p0, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->context:Landroid/content/Context;

    .line 63
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->backToBookView6:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->back:Landroid/widget/Button;

    .line 64
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 65
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    if-ne v0, v1, :cond_1

    .line 66
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v0, "bookname"

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->back:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "container_id"

    .line 70
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->containerId:J

    .line 71
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object p1

    iget-wide v0, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->containerId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/readium/sdk/android/launcher/ContainerHolder;->get(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;

    move-result-object p1

    if-nez p1, :cond_0

    .line 73
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->finish()V

    return-void

    .line 76
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Container;->getDefaultPackage()Lorg/readium/sdk/android/Package;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->pckg:Lorg/readium/sdk/android/Package;

    .line 80
    :cond_1
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->tableOfContents:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 82
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->getNavigationTable()Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->setListViewContent(Landroid/widget/ListView;Lorg/readium/sdk/android/components/navigation/NavigationTable;)V

    .line 84
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->initListener()V

    return-void
.end method

.method protected setListViewContent(Landroid/widget/ListView;Lorg/readium/sdk/android/components/navigation/NavigationTable;)V
    .locals 3

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ""

    invoke-direct {p0, p2, v0, v1}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 91
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p2, v1}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 92
    new-instance v2, Lorg/readium/sdk/android/launcher/BookListAdapter;

    invoke-direct {v2, p0, v0}, Lorg/readium/sdk/android/launcher/BookListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 93
    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 94
    new-instance v0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;

    invoke-direct {v0, p0, v1, p2}, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;-><init>(Lorg/readium/sdk/android/launcher/NavigationTableActivity;Ljava/util/List;Lorg/readium/sdk/android/components/navigation/NavigationTable;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
