.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageResellerPromotionActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;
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

.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;Lde/telekom/epub/business/beans/BeanResellerFtu;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->showShopLogo(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private showShopLogo(Landroid/graphics/Bitmap;)V
    .locals 3

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 79
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 80
    iget-object v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v2, p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setLogoBitmap(Landroid/graphics/Bitmap;)V

    .line 81
    iget-object v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$100(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 82
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$200(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 83
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$100(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 85
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$200(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 86
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$100(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 88
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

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

    .line 62
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener$1;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 44
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method
