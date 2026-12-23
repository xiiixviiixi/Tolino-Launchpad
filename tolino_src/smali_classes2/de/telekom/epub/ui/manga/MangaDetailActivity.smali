.class public final Lde/telekom/epub/ui/manga/MangaDetailActivity;
.super Landroid/app/Activity;
.source "MangaDetailActivity.java"


# static fields
.field private static final PAGE_SIZE:I = 0x5

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# instance fields
.field private batteryIcon:Landroid/widget/ImageView;

.field private continueButton:Landroid/widget/TextView;

.field private countView:Landroid/widget/TextView;

.field private coverView:Landroid/widget/ImageView;

.field private destroyed:Z

.field private final handler:Landroid/os/Handler;

.field private list:Landroid/widget/LinearLayout;

.field private loadGen:I

.field private nameView:Landroid/widget/TextView;

.field private nextButton:Landroid/view/View;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private placeholder:Landroid/widget/TextView;

.field private prevButton:Landroid/view/View;

.field private progressBar:Landroid/widget/ProgressBar;

.field private progressText:Landroid/widget/TextView;

.field private rootView:Landroid/view/View;

.field private series:Lde/telekom/epub/ui/manga/MangaStore$Series;

.field private seriesId:Ljava/lang/String;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    .line 50
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 51
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    .line 52
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    .line 53
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->openContinue()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)V
    .registers 2

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->seriesId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I
    .registers 1

    .line 26
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    return p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$Series;
    .registers 2

    .line 26
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindSeries()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;
    .registers 1

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private applyLightButton()V
    .registers 7

    .line 139
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 140
    const-string v1, "apply"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    .line 143
    goto :goto_36

    .line 141
    :catchall_1d
    move-exception v0

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :goto_36
    return-void
.end method

.method private bindCover()V
    .registers 8

    .line 292
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    if-eqz v0, :cond_28

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v4, :cond_9

    goto :goto_28

    .line 293
    :cond_9
    nop

    .line 294
    iget-object v1, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 296
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    .line 297
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    .line 298
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 299
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 319
    return-void

    .line 292
    :cond_28
    :goto_28
    return-void
.end method

.method private bindSeries()V
    .registers 7

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    const/16 v1, 0x8

    if-nez v0, :cond_1e

    .line 259
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    const-string v2, "Series not found"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    :cond_f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-eqz v0, :cond_16

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 261
    :cond_16
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 262
    :cond_1d
    return-void

    .line 264
    :cond_1e
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v2, :cond_27

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    :cond_27
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->countView:Landroid/widget/TextView;

    const/4 v2, 0x1

    if-eqz v0, :cond_57

    .line 266
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 267
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ne v4, v2, :cond_4a

    const-string v4, " VOLUME"

    goto :goto_4c

    :cond_4a
    const-string v4, " VOLUMES"

    :goto_4c
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 266
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    :cond_57
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_64

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 270
    :cond_64
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressText:Landroid/widget/TextView;

    if-eqz v0, :cond_cc

    .line 271
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_72

    const-string v0, "FINISHED"

    goto :goto_7d

    .line 272
    :cond_72
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-ne v0, v2, :cond_7b

    const-string v0, "READING"

    goto :goto_7d

    :cond_7b
    const-string v0, "UNREAD"

    .line 273
    :goto_7d
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    if-lez v3, :cond_a9

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " / "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " pages"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_aa

    .line 275
    :cond_a9
    nop

    .line 276
    :goto_aa
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressText:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual {v5}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "% \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    :cond_cc
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    const/4 v3, 0x0

    if-eqz v0, :cond_de

    .line 279
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueVolume()Lde/telekom/epub/ui/manga/MangaStore$Volume;

    move-result-object v0

    .line 280
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-nez v0, :cond_da

    goto :goto_db

    :cond_da
    const/4 v1, 0x0

    :goto_db
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 282
    :cond_de
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    if-eqz v0, :cond_ee

    .line 283
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 286
    :cond_ee
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V

    .line 287
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v1

    if-lt v0, v1, :cond_100

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v0

    sub-int/2addr v0, v2

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 288
    :cond_100
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V

    .line 289
    return-void
.end method

.method private continueVolume()Lde/telekom/epub/ui/manga/MangaStore$Volume;
    .registers 6

    .line 322
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v0, :cond_62

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_62

    .line 323
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastVolumeIndex:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 324
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 325
    iget v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v2, :cond_33

    return-object v0

    .line 326
    :cond_33
    const/4 v0, 0x0

    :goto_34
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_57

    .line 327
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 328
    iget v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v3, :cond_56

    iget v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-ge v3, v4, :cond_53

    goto :goto_56

    .line 326
    :cond_53
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 328
    :cond_56
    :goto_56
    return-object v2

    .line 330
    :cond_57
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    return-object v0

    .line 322
    :cond_62
    :goto_62
    const/4 v0, 0x0

    return-object v0
.end method

.method private loadSeries()V
    .registers 4

    .line 223
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->seriesId:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 224
    :cond_5
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    .line 225
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 226
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;I)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 240
    return-void
.end method

.method private openContinue()V
    .registers 4

    .line 334
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueVolume()Lde/telekom/epub/ui/manga/MangaStore$Volume;

    move-result-object v0

    .line 335
    if-nez v0, :cond_7

    return-void

    .line 336
    :cond_7
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    iget v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v2, :cond_10

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    goto :goto_11

    :cond_10
    const/4 v0, 0x1

    :goto_11
    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaOpen;->openMangaVolume(Landroid/app/Activity;Ljava/io/File;I)V

    .line 337
    return-void
.end method

.method private pageCount()I
    .registers 3

    .line 243
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 244
    :cond_6
    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private registerStatus()V
    .registers 4

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 148
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$5;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 155
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 156
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 157
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 158
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 159
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 160
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 163
    goto :goto_44

    .line 161
    :catchall_2b
    move-exception v0

    .line 162
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    :goto_44
    return-void
.end method

.method private renderList()V
    .registers 13

    .line 340
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_152

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v0, :cond_a

    goto/16 :goto_152

    .line 341
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v0

    .line 342
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-lt v1, v0, :cond_16

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 343
    :cond_16
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    const/4 v2, 0x0

    if-gez v1, :cond_1d

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 344
    :cond_1d
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    const/4 v5, 0x1

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-lez v3, :cond_45

    const/4 v3, 0x1

    goto :goto_46

    :cond_45
    const/4 v3, 0x0

    :goto_46
    invoke-static {v1, v3}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 346
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    sub-int/2addr v0, v5

    if-ge v3, v0, :cond_52

    const/4 v0, 0x1

    goto :goto_53

    :cond_52
    const/4 v0, 0x0

    :goto_53
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 348
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v0, :cond_151

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_69

    goto/16 :goto_151

    .line 350
    :cond_69
    const-string v0, "manga_volume_row"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 351
    if-nez v0, :cond_74

    return-void

    .line 352
    :cond_74
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 353
    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    mul-int/lit8 v3, v3, 0x5

    .line 354
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v6, v3, 0x5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 355
    nop

    :goto_8b
    if-ge v3, v4, :cond_150

    .line 356
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v6, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 357
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v7, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 358
    const-string v8, "manga_row_title"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 359
    const-string v9, "manga_row_tag"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 360
    const-string v10, "manga_row_progress"

    invoke-static {p0, v10}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 361
    if-eqz v8, :cond_c8

    iget-object v11, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    :cond_c8
    if-eqz v9, :cond_cf

    iget-object v8, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    :cond_cf
    if-eqz v10, :cond_13f

    .line 364
    iget v8, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v8, :cond_dd

    iget v8, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v9, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lt v8, v9, :cond_dd

    const/4 v8, 0x1

    goto :goto_de

    :cond_dd
    const/4 v8, 0x0

    .line 365
    :goto_de
    if-eqz v8, :cond_e6

    .line 366
    const-string v9, "DONE"

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_12f

    .line 367
    :cond_e6
    iget v9, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v9, :cond_10d

    .line 368
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v11, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-static {v2, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " / "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v11, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_12f

    .line 369
    :cond_10d
    iget v9, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v9, :cond_12a

    .line 370
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "P. "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v11, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_12f

    .line 372
    :cond_12a
    const-string v9, "UNREAD"

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    :goto_12f
    if-nez v8, :cond_13a

    iget v8, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v8, :cond_136

    goto :goto_13a

    :cond_136
    const v8, -0xbbbbbc

    goto :goto_13c

    :cond_13a
    :goto_13a
    const/high16 v8, -0x1000000

    :goto_13c
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 376
    :cond_13f
    new-instance v8, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;

    invoke-direct {v8, p0, v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 383
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 355
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8b

    .line 385
    :cond_150
    return-void

    .line 349
    :cond_151
    :goto_151
    return-void

    .line 340
    :cond_152
    :goto_152
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 212
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 213
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 214
    :cond_b
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 248
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v0

    .line 249
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    add-int/2addr v1, p1

    .line 250
    if-ltz v1, :cond_25

    if-lt v1, v0, :cond_c

    goto :goto_25

    .line 251
    :cond_c
    iput v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 252
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    .line 253
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V

    .line 254
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 255
    return-void

    .line 250
    :cond_25
    :goto_25
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 191
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 192
    :cond_5
    const-string v0, "head_battery_full"

    .line 194
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 195
    if-eqz v1, :cond_53

    .line 196
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 197
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 198
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 199
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 200
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 201
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 202
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 203
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 204
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 205
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 207
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 208
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 209
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 167
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateWifiIcon()V

    .line 168
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateBatteryIcon()V

    .line 169
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 173
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 175
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 176
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 177
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 178
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 179
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 180
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 181
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 182
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 183
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 186
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 187
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 188
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 57
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    const-string p1, "activity_manga_detail"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 59
    if-nez p1, :cond_18

    .line 60
    const-string p1, "TOLINO_MANGA"

    const-string v0, "activity_manga_detail layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->finish()V

    .line 62
    return-void

    .line 64
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setContentView(I)V

    .line 66
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_23

    const/4 p1, 0x0

    goto :goto_2d

    :cond_23
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "series_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_2d
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->seriesId:Ljava/lang/String;

    .line 67
    const-string p1, "manga_detail_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    .line 68
    const-string p1, "manga_detail_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 69
    const-string p1, "manga_detail_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 70
    const-string p1, "manga_detail_cover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    .line 71
    const-string p1, "manga_detail_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    .line 72
    const-string p1, "manga_detail_name"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    .line 73
    const-string p1, "manga_detail_count"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->countView:Landroid/widget/TextView;

    .line 74
    const-string p1, "manga_detail_progress"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    .line 75
    const-string p1, "manga_detail_progress_text"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressText:Landroid/widget/TextView;

    .line 76
    const-string p1, "manga_detail_continue"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    .line 77
    const-string p1, "manga_detail_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    .line 78
    const-string p1, "manga_detail_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    .line 79
    const-string p1, "manga_detail_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    .line 80
    const-string p1, "manga_detail_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    .line 82
    const-string p1, "manga_detail_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 83
    if-eqz p1, :cond_101

    .line 84
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    :cond_101
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-eqz p1, :cond_10d

    .line 92
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$2;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    :cond_10d
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_119

    .line 100
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    :cond_119
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_125

    .line 108
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$4;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    :cond_125
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 218
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z

    .line 219
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 220
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 128
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_10

    .line 131
    :try_start_7
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 132
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 133
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 135
    :cond_10
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 119
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 120
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->applyLightButton()V

    .line 121
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->registerStatus()V

    .line 122
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateStatusIcons()V

    .line 123
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V

    .line 124
    return-void
.end method
