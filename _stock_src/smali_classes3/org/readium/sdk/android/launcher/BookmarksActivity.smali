.class public Lorg/readium/sdk/android/launcher/BookmarksActivity;
.super Landroid/app/Activity;
.source "BookmarksActivity.java"


# static fields
.field protected static final TAG:Ljava/lang/String; = "BookmarksActivity"


# instance fields
.field private back:Landroid/widget/Button;

.field private container:Lorg/readium/sdk/android/Container;

.field private containerId:J

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/android/launcher/BookmarksActivity;)Landroid/content/Context;
    .locals 0

    .line 47
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lorg/readium/sdk/android/launcher/BookmarksActivity;)J
    .locals 2

    .line 47
    iget-wide v0, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->containerId:J

    return-wide v0
.end method

.method static synthetic access$200(Lorg/readium/sdk/android/launcher/BookmarksActivity;)Lorg/readium/sdk/android/Container;
    .locals 0

    .line 47
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->container:Lorg/readium/sdk/android/Container;

    return-object p0
.end method

.method private initListener()V
    .locals 2

    .line 123
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->back:Landroid/widget/Button;

    new-instance v1, Lorg/readium/sdk/android/launcher/BookmarksActivity$3;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/BookmarksActivity$3;-><init>(Lorg/readium/sdk/android/launcher/BookmarksActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setListViewContent(Landroid/widget/ListView;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ListView;",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/launcher/model/Bookmark;",
            ">;)V"
        }
    .end annotation

    .line 81
    new-instance v0, Lorg/readium/sdk/android/launcher/BookmarkListAdapter;

    invoke-direct {v0, p0, p2}, Lorg/readium/sdk/android/launcher/BookmarkListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 82
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 83
    new-instance v1, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;

    invoke-direct {v1, p0, p2}, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;-><init>(Lorg/readium/sdk/android/launcher/BookmarksActivity;Ljava/util/List;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 100
    new-instance v1, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;

    invoke-direct {v1, p0, p2, v0}, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;-><init>(Lorg/readium/sdk/android/launcher/BookmarksActivity;Ljava/util/List;Lorg/readium/sdk/android/launcher/BookmarkListAdapter;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 57
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->book_marks:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->setContentView(I)V

    .line 60
    iput-object p0, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->context:Landroid/content/Context;

    .line 61
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->backToBookView7:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->back:Landroid/widget/Button;

    .line 62
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 63
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    if-ne v0, v1, :cond_0

    .line 64
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "bookname"

    .line 66
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "container_id"

    .line 67
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->containerId:J

    .line 68
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object p1

    iget-wide v1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->containerId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/readium/sdk/android/launcher/ContainerHolder;->get(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->container:Lorg/readium/sdk/android/Container;

    .line 69
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->back:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 73
    :cond_0
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->bookmarks:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 75
    invoke-static {}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getInstance()Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v1}, Lorg/readium/sdk/android/Container;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getBookmarks(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->setListViewContent(Landroid/widget/ListView;Ljava/util/List;)V

    .line 77
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->initListener()V

    return-void
.end method
