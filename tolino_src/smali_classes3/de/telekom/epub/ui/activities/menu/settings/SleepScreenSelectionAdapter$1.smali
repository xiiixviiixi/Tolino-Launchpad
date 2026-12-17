.class Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;
.super Ljava/lang/Object;
.source "SleepScreenSelectionAdapter.java"

# interfaces
.implements Lde/telekom/epub/utils/BitmapUtils$BitmapLoadingCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->onBindViewHolder(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

.field final synthetic val$holder:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;->val$holder:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBitmapLoaded(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;->val$holder:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onShowLoadingPicture(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 58
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$1;->val$holder:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
