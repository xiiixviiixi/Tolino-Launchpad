.class Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageResellerListAdapter.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LogoImageListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

.field private final viewHolder:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanResellerFtu;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->this$0:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->viewHolder:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    .line 34
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->showShopLogo(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private showShopLogo(Landroid/graphics/Bitmap;)V
    .locals 3

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 64
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 65
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v2, p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setLogoBitmap(Landroid/graphics/Bitmap;)V

    .line 66
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->viewHolder:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    iget-object v2, v2, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 67
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->viewHolder:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 68
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->viewHolder:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 70
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->viewHolder:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 71
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->viewHolder:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;

    iget-object p1, p1, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$ViewHolder;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 73
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setBitmapRequested(Z)V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    .line 46
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 52
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->this$0:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->access$100(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;-><init>(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 26
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method
