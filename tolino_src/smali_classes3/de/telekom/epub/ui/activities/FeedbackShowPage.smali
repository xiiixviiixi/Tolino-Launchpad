.class public Lde/telekom/epub/ui/activities/FeedbackShowPage;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "FeedbackShowPage.java"


# static fields
.field public static final imagePathPref:Ljava/lang/String; = "imagePathPref"


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FeedbackShowPage;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/FeedbackShowPage;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 76
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FeedbackShowPage;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private rotateShowScreenshot()V
    .locals 4

    const v0, 0x7f0802f5

    .line 39
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 40
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "imagePathPref"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-static {v1}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$frL6Hc85cN_BjUCa15WxPKyf0F8;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$frL6Hc85cN_BjUCa15WxPKyf0F8;-><init>(Lde/telekom/epub/ui/activities/FeedbackShowPage;Ljava/lang/String;)V

    .line 42
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 60
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 61
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lde/telekom/epub/ui/activities/-$$Lambda$roEvqRBO35CWZrChpEhsNc8qv14;

    invoke-direct {v2, v0}, Lde/telekom/epub/ui/activities/-$$Lambda$roEvqRBO35CWZrChpEhsNc8qv14;-><init>(Landroid/widget/ImageView;)V

    sget-object v0, Lde/telekom/epub/ui/activities/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 62
    invoke-virtual {v1, v2, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 63
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method


# virtual methods
.method public disposeAll()V
    .locals 1

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FeedbackShowPage;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 81
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FeedbackShowPage;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public synthetic lambda$onCreate$0$FeedbackShowPage(Landroid/view/View;)V
    .locals 0

    .line 34
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->finish()V

    return-void
.end method

.method public synthetic lambda$rotateShowScreenshot$1$FeedbackShowPage(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 43
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 44
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedOrientation()I

    move-result p1

    .line 45
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result p2

    const/16 v1, 0x15

    if-eq p2, v1, :cond_2

    .line 46
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    if-nez p1, :cond_0

    const/high16 p1, 0x43870000    # 270.0f

    .line 48
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 49
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    if-ne p1, p2, :cond_1

    const/high16 p1, 0x42b40000    # 90.0f

    .line 51
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 52
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/16 p2, 0x9

    if-ne p1, p2, :cond_2

    const/high16 p1, 0x43340000    # 180.0f

    .line 54
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 55
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_2
    :goto_0
    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 31
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0022

    .line 32
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->setContentView(I)V

    const p1, 0x7f0802f6

    .line 33
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f0e0298

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0800bf

    .line 34
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$aH5mqQYWHtqAc_njqnS8yK5F0AI;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$aH5mqQYWHtqAc_njqnS8yK5F0AI;-><init>(Lde/telekom/epub/ui/activities/FeedbackShowPage;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->rotateShowScreenshot()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 68
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->disposeAll()V

    .line 69
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method
