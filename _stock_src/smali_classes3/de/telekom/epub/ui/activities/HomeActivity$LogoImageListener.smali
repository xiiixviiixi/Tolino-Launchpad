.class Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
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
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V
    .locals 0

    .line 237
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 247
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 248
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$1;-><init>(Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$2;-><init>(Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 237
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method
