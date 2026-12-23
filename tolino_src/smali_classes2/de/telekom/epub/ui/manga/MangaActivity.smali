.class public final Lde/telekom/epub/ui/manga/MangaActivity;
.super Landroid/app/Activity;
.source "MangaActivity.java"


# static fields
.field private static final PAGE_SIZE:I = 0x4

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# instance fields
.field private all:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Series;",
            ">;"
        }
    .end annotation
.end field

.field private batteryIcon:Landroid/widget/ImageView;

.field private destroyed:Z

.field private emptyBody:Landroid/widget/TextView;

.field private emptyBox:Landroid/view/View;

.field private emptyTitle:Landroid/widget/TextView;

.field private filter:I

.field private final filterHits:[Landroid/view/View;

.field private final filterLabels:[Landroid/widget/TextView;

.field private grid:Landroid/widget/LinearLayout;

.field private final handler:Landroid/os/Handler;

.field private nextButton:Landroid/view/View;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private prevButton:Landroid/view/View;

.field private rootView:Landroid/view/View;

.field private scanGen:I

.field private final shown:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Series;",
            ">;"
        }
    .end annotation
.end field

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;

    .line 41
    const/4 v0, 0x4

    new-array v1, v0, [Landroid/view/View;

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterHits:[Landroid/view/View;

    .line 42
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterLabels:[Landroid/widget/TextView;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    .line 52
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    .line 53
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 54
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    .line 55
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    .line 56
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->scan()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;
    .registers 1

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/manga/MangaActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/os/Handler;
    .registers 1

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 1

    .line 30
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/manga/MangaActivity;I)I
    .registers 2

    .line 30
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    return p1
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/manga/MangaActivity;I)I
    .registers 2

    .line 30
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 1

    .line 30
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    return p0
.end method

.method static synthetic access$408(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 3

    .line 30
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    return v0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->applyFilter()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/MangaActivity;I)V
    .registers 2

    .line 30
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/MangaActivity;)Z
    .registers 1

    .line 30
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 1

    .line 30
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    return p0
.end method

.method private applyFilter()V
    .registers 8

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 277
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_7
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_40

    .line 278
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 279
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    if-eqz v4, :cond_36

    if-ne v4, v3, :cond_22

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-eq v4, v3, :cond_36

    :cond_22
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2b

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-eqz v4, :cond_36

    :cond_2b
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    const/4 v6, 0x3

    if-ne v4, v6, :cond_35

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-ne v4, v5, :cond_35

    goto :goto_36

    :cond_35
    const/4 v3, 0x0

    .line 283
    :cond_36
    :goto_36
    if-eqz v3, :cond_3d

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 277
    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 285
    :cond_40
    const/4 v1, 0x0

    :goto_41
    const/4 v2, 0x4

    if-ge v1, v2, :cond_57

    .line 286
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterLabels:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v2, :cond_54

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    if-ne v1, v4, :cond_50

    const/4 v4, 0x1

    goto :goto_51

    :cond_50
    const/4 v4, 0x0

    :goto_51
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 285
    :cond_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 288
    :cond_57
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->renderPage()V

    .line 289
    return-void
.end method

.method private applyLightButton()V
    .registers 7

    .line 172
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 173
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

    .line 176
    goto :goto_36

    .line 174
    :catchall_1d
    move-exception v0

    .line 175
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

    .line 177
    :goto_36
    return-void
.end method

.method private bindCard(Landroid/view/View;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 12

    .line 369
    const-string v0, "manga_card_title"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 370
    const-string v1, "manga_card_badge"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 371
    const-string v2, "manga_card_placeholder"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/TextView;

    .line 372
    const-string v2, "manga_card_cover"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/ImageView;

    .line 373
    const-string v2, "manga_card_progress"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    .line 374
    const-string v3, "manga_card_volumes"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 376
    if-eqz v0, :cond_51

    iget-object v4, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    :cond_51
    if-eqz v1, :cond_58

    iget-object v0, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 378
    :cond_58
    if-eqz v8, :cond_5f

    iget-object v0, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    :cond_5f
    if-eqz v2, :cond_68

    invoke-virtual {p2}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 380
    :cond_68
    if-eqz v3, :cond_94

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Vol. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumeNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 383
    :cond_94
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$8;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/manga/MangaActivity$8;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 397
    if-eqz v7, :cond_be

    .line 398
    iget-object p1, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v7, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 399
    const/4 p1, 0x0

    invoke-virtual {v7, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 400
    if-eqz v8, :cond_ad

    const/4 p1, 0x0

    invoke-virtual {v8, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 401
    :cond_ad
    nop

    .line 402
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 403
    nop

    .line 404
    new-instance p1, Lde/telekom/epub/ui/manga/MangaActivity$9;

    move-object v3, p1

    move-object v4, p0

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lde/telekom/epub/ui/manga/MangaActivity$9;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 425
    :cond_be
    return-void
.end method

.method private pageCount()I
    .registers 3

    .line 292
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private registerStatus()V
    .registers 4

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 181
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$6;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 188
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 189
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 190
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 191
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 192
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 193
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 196
    goto :goto_44

    .line 194
    :catchall_2b
    move-exception v0

    .line 195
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

    .line 197
    :goto_44
    return-void
.end method

.method private renderPage()V
    .registers 14

    .line 313
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_102

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v0, :cond_a

    goto/16 :goto_102

    .line 314
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->pageCount()I

    move-result v0

    .line 315
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    if-lt v1, v0, :cond_16

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 316
    :cond_16
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    const/4 v2, 0x0

    if-gez v1, :cond_1d

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 317
    :cond_1d
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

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

    .line 318
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->prevButton:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    if-lez v3, :cond_45

    const/4 v3, 0x1

    goto :goto_46

    :cond_45
    const/4 v3, 0x0

    :goto_46
    invoke-static {v1, v3}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 319
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->nextButton:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    sub-int/2addr v0, v5

    if-ge v3, v0, :cond_51

    goto :goto_52

    :cond_51
    const/4 v5, 0x0

    :goto_52
    invoke-static {v1, v5}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 322
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 323
    const-string v0, "NO MANGA YET"

    const-string v1, "Copy .cbz, .cbr, .zip, .epub or .pdf files to /storage/sdcard1/manga\n\nFolders become series. Loose files become single volumes.\n\nTap the refresh icon to rescan."

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->showEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    return-void

    .line 329
    :cond_6a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 330
    const-string v0, "NO SERIES HERE"

    const-string v1, "No manga in this filter."

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->showEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    return-void

    .line 333
    :cond_7a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBox:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 336
    const-string v0, "manga_card_item"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 337
    if-nez v0, :cond_91

    return-void

    .line 338
    :cond_91
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 339
    iget v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    mul-int/lit8 v3, v3, 0x4

    .line 340
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v4

    .line 341
    const/4 v5, 0x0

    :goto_a0
    const/4 v6, 0x2

    if-ge v5, v6, :cond_101

    .line 342
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 343
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 344
    const/high16 v8, 0x40000000    # 2.0f

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 345
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 347
    if-lez v5, :cond_c1

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {p0, v9}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 348
    :cond_c1
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    const/4 v8, 0x0

    :goto_c5
    if-ge v8, v6, :cond_f9

    .line 350
    mul-int/lit8 v9, v5, 0x2

    add-int/2addr v9, v3

    add-int/2addr v9, v8

    .line 352
    iget-object v11, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v9, v11, :cond_e3

    .line 353
    invoke-virtual {v1, v0, v7, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v11

    .line 354
    iget-object v12, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0, v11, v9}, Lde/telekom/epub/ui/manga/MangaActivity;->bindCard(Landroid/view/View;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    goto :goto_e8

    .line 356
    :cond_e3
    new-instance v11, Landroid/view/View;

    invoke-direct {v11, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 358
    :goto_e8
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v2, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 360
    iput v4, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 361
    iput v4, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 362
    invoke-virtual {v7, v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    add-int/lit8 v8, v8, 0x1

    goto :goto_c5

    .line 364
    :cond_f9
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 341
    add-int/lit8 v5, v5, 0x1

    goto :goto_a0

    .line 366
    :cond_101
    return-void

    .line 313
    :cond_102
    :goto_102
    return-void
.end method

.method private scan()V
    .registers 4

    .line 256
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    .line 257
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    .line 258
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 259
    new-instance v2, Lde/telekom/epub/ui/manga/MangaActivity$7;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity$7;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;I)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 273
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 245
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 246
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 247
    :cond_b
    return-void
.end method

.method private showEmpty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 306
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBox:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBody:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 296
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->pageCount()I

    move-result v0

    .line 297
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    add-int/2addr v1, p1

    .line 298
    if-ltz v1, :cond_25

    if-lt v1, v0, :cond_c

    goto :goto_25

    .line 299
    :cond_c
    iput v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 300
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    .line 301
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->renderPage()V

    .line 302
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 303
    return-void

    .line 298
    :cond_25
    :goto_25
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 224
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 225
    :cond_5
    const-string v0, "head_battery_full"

    .line 227
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 228
    if-eqz v1, :cond_53

    .line 229
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 230
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 231
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 232
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 233
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 234
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 235
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 236
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 237
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 238
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 240
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 241
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 242
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 200
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateWifiIcon()V

    .line 201
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateBatteryIcon()V

    .line 202
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 206
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 208
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 209
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 210
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 211
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 212
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 213
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 214
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 215
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 216
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 219
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 220
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 221
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 60
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    const-string p1, "activity_manga_shelf"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 62
    if-nez p1, :cond_18

    .line 63
    const-string p1, "TOLINO_MANGA"

    const-string v0, "activity_manga_shelf layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->finish()V

    .line 65
    return-void

    .line 67
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->setContentView(I)V

    .line 69
    const-string p1, "manga_shelf_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    .line 70
    const-string p1, "manga_shelf_grid"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    .line 71
    const-string p1, "manga_shelf_empty"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBox:Landroid/view/View;

    .line 72
    const-string p1, "manga_shelf_empty_title"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyTitle:Landroid/widget/TextView;

    .line 73
    const-string p1, "manga_shelf_empty_body"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBody:Landroid/widget/TextView;

    .line 74
    const-string p1, "manga_shelf_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->prevButton:Landroid/view/View;

    .line 75
    const-string p1, "manga_shelf_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->nextButton:Landroid/view/View;

    .line 76
    const-string p1, "manga_shelf_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->pageLabel:Landroid/widget/TextView;

    .line 77
    const-string p1, "manga_shelf_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 78
    const-string p1, "manga_shelf_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 80
    const-string p1, "manga_shelf_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 81
    if-eqz p1, :cond_b3

    .line 82
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$1;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    :cond_b3
    const-string p1, "manga_shelf_refresh"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 90
    if-eqz p1, :cond_c7

    .line 91
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$2;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    :cond_c7
    nop

    .line 101
    const-string p1, "manga_filter_all"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 102
    const-string v0, "manga_filter_reading"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 103
    const-string v1, "manga_filter_unread"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 104
    const-string v2, "manga_filter_finished"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    filled-new-array {p1, v0, v1, v2}, [I

    move-result-object p1

    .line 106
    nop

    .line 107
    const-string v0, "manga_filter_all_label"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 108
    const-string v1, "manga_filter_reading_label"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 109
    const-string v2, "manga_filter_unread_label"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 110
    const-string v3, "manga_filter_finished_label"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    .line 112
    const/4 v1, 0x0

    :goto_102
    const/4 v2, 0x4

    if-ge v1, v2, :cond_12d

    .line 113
    nop

    .line 114
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterHits:[Landroid/view/View;

    aget v3, p1, v1

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    aput-object v3, v2, v1

    .line 115
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterLabels:[Landroid/widget/TextView;

    aget v3, v0, v1

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    aput-object v3, v2, v1

    .line 116
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterHits:[Landroid/view/View;

    aget-object v2, v2, v1

    if-eqz v2, :cond_12a

    .line 117
    new-instance v3, Lde/telekom/epub/ui/manga/MangaActivity$3;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/manga/MangaActivity$3;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    :cond_12a
    add-int/lit8 v1, v1, 0x1

    goto :goto_102

    .line 131
    :cond_12d
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_139

    .line 132
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$4;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    :cond_139
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_145

    .line 140
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$5;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    :cond_145
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->applyFilter()V

    .line 148
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 251
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z

    .line 252
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 253
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 161
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_10

    .line 164
    :try_start_7
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 165
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 166
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 168
    :cond_10
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 152
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 153
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->applyLightButton()V

    .line 154
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->registerStatus()V

    .line 155
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateStatusIcons()V

    .line 156
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->scan()V

    .line 157
    return-void
.end method
