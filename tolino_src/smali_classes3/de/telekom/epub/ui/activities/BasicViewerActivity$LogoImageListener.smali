.class Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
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
.field private resellerLogo:Landroid/widget/ImageView;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/widget/ImageView;)V
    .locals 0

    .line 488
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 489
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->resellerLogo:Landroid/widget/ImageView;

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;)Landroid/widget/ImageView;
    .locals 0

    .line 483
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->resellerLogo:Landroid/widget/ImageView;

    return-object p0
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 501
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 502
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 514
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 483
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method
