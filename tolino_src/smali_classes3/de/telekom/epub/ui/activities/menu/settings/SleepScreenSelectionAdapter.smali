.class public Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SleepScreenSelectionAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final bitmapList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final filter:Ljava/io/FilenameFilter;

.field private final imageDir:Ljava/io/File;

.field private final imageList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private listener:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Ljava/io/FilenameFilter;Ljava/io/File;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->bitmapList:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->imageList:Ljava/util/List;

    .line 35
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->filter:Ljava/io/FilenameFilter;

    .line 36
    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->imageDir:Ljava/io/File;

    .line 37
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->startImageAdd()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/util/List;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->bitmapList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/util/List;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->imageList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/io/File;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->imageDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/io/FilenameFilter;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->filter:Ljava/io/FilenameFilter;

    return-object p0
.end method


# virtual methods
.method public getImageList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->imageList:Ljava/util/List;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->imageList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 25
    check-cast p1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->onBindViewHolder(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;I)V
    .locals 3

    .line 52
    iget-object v0, p1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->bitmapList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge v0, p2, :cond_0

    .line 54
    new-instance v0, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;)V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->imageList:Ljava/util/List;

    .line 66
    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object v2, p1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getMaxWidth()I

    move-result v2

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getMaxHeight()I

    move-result p1

    invoke-direct {v0, v1, p2, v2, p1}, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;-><init>(Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;Ljava/lang/String;II)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/String;

    invoke-virtual {v0, p1}, Lde/telekom/epub/utils/BitmapUtils$AsyncBitmapLoadingTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 68
    :cond_0
    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->bitmapList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;
    .locals 2

    .line 44
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0b007a

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 45
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->listener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    new-instance p2, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;

    invoke-direct {p2, p1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->listener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public startImageAdd()V
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 93
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
