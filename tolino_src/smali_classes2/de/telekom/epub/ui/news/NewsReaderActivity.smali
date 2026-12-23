.class public final Lde/telekom/epub/ui/news/NewsReaderActivity;
.super Landroid/app/Activity;
.source "NewsReaderActivity.java"


# static fields
.field private static final BODY_SIZES_SP:[F

.field static final EXTRA_BODY:Ljava/lang/String; = "body"

.field static final EXTRA_CATEGORY:Ljava/lang/String; = "category"

.field static final EXTRA_DATE:Ljava/lang/String; = "date"

.field static final EXTRA_FEED_TITLE:Ljava/lang/String; = "feedTitle"

.field static final EXTRA_IMAGE:Ljava/lang/String; = "image"

.field static final EXTRA_LINK:Ljava/lang/String; = "link"

.field static final EXTRA_SOURCE:Ljava/lang/String; = "source"

.field static final EXTRA_TAKEAWAYS:Ljava/lang/String; = "takeaways"

.field static final EXTRA_TITLE:Ljava/lang/String; = "title"

.field private static final READER_IMAGE_WIDTH:I = 0x2d0

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_NEWS"

.field private static final TAKEAWAY_SCALE:F = 0.82051283f


# instance fields
.field private batteryIcon:Landroid/widget/ImageView;

.field private bodyView:Landroid/widget/TextView;

.field private downX:F

.field private downY:F

.field private dragged:Z

.field private fontButton:Landroid/widget/ImageView;

.field private fontIndex:I

.field private headlineView:Landroid/widget/TextView;

.field private leadImage:Landroid/widget/ImageView;

.field private link:Ljava/lang/String;

.field private metaView:Landroid/widget/TextView;

.field private rootView:Landroid/view/View;

.field private scroll:Landroid/widget/ScrollView;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private final takeawayViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private takeawaysBox:Landroid/widget/LinearLayout;

.field private takeawaysList:Landroid/widget/LinearLayout;

.field private touchSlop:I

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_a

    sput-object v0, Lde/telekom/epub/ui/news/NewsReaderActivity;->BODY_SIZES_SP:[F

    return-void

    nop

    :array_a
    .array-data 4
        0x41840000    # 16.5f
        0x419c0000    # 19.5f
        0x41b40000    # 22.5f
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawayViews:Ljava/util/ArrayList;

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->link:Ljava/lang/String;

    .line 60
    const/4 v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I

    .line 61
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->turns:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/news/NewsReaderActivity;)I
    .registers 1

    .line 28
    iget p0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I

    return p0
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/news/NewsReaderActivity;I)I
    .registers 2

    .line 28
    iput p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I

    return p1
.end method

.method static synthetic access$100()[F
    .registers 1

    .line 28
    sget-object v0, Lde/telekom/epub/ui/news/NewsReaderActivity;->BODY_SIZES_SP:[F

    return-object v0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/news/NewsReaderActivity;)V
    .registers 1

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->applyFontSize()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/news/NewsReaderActivity;)F
    .registers 1

    .line 28
    iget p0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->downX:F

    return p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/news/NewsReaderActivity;F)F
    .registers 2

    .line 28
    iput p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->downX:F

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/news/NewsReaderActivity;)F
    .registers 1

    .line 28
    iget p0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->downY:F

    return p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/news/NewsReaderActivity;F)F
    .registers 2

    .line 28
    iput p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->downY:F

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/news/NewsReaderActivity;)Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->dragged:Z

    return p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/news/NewsReaderActivity;Z)Z
    .registers 2

    .line 28
    iput-boolean p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->dragged:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/news/NewsReaderActivity;)I
    .registers 1

    .line 28
    iget p0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->touchSlop:I

    return p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/news/NewsReaderActivity;)Landroid/widget/ScrollView;
    .registers 1

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/news/NewsReaderActivity;I)V
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->turnReaderPage(I)V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/news/NewsReaderActivity;)V
    .registers 1

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->updateStatusIcons()V

    return-void
.end method

.method private applyFontSize()V
    .registers 5

    .line 226
    iget v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I

    .line 227
    if-ltz v0, :cond_9

    sget-object v1, Lde/telekom/epub/ui/news/NewsReaderActivity;->BODY_SIZES_SP:[F

    array-length v1, v1

    if-lt v0, v1, :cond_a

    :cond_9
    const/4 v0, 0x1

    .line 228
    :cond_a
    sget-object v1, Lde/telekom/epub/ui/news/NewsReaderActivity;->BODY_SIZES_SP:[F

    aget v0, v1, v0

    .line 229
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->bodyView:Landroid/widget/TextView;

    const/4 v2, 0x2

    if-eqz v1, :cond_16

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 230
    :cond_16
    const v1, 0x3f520d21

    mul-float v0, v0, v1

    .line 231
    const/4 v1, 0x0

    :goto_1c
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawayViews:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_32

    .line 232
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawayViews:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 231
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    .line 234
    :cond_32
    return-void
.end method

.method private applyLightButton()V
    .registers 7

    .line 257
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 258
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

    .line 261
    goto :goto_36

    .line 259
    :catchall_1d
    move-exception v0

    .line 260
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NEWS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    :goto_36
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 265
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 266
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/news/NewsReaderActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsReaderActivity$4;-><init>(Lde/telekom/epub/ui/news/NewsReaderActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 273
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 274
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 275
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 276
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 277
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 278
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 281
    goto :goto_44

    .line 279
    :catchall_2b
    move-exception v0

    .line 280
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NEWS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    :goto_44
    return-void
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 222
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_9
    return-object p0
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 330
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 331
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 332
    :cond_b
    return-void
.end method

.method private turnReaderPage(I)V
    .registers 7

    .line 335
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_76

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_76

    .line 336
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    .line 337
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 338
    sub-int/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 339
    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v0, v3

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 340
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v4

    .line 341
    mul-int p1, p1, v0

    add-int/2addr p1, v4

    .line 342
    if-gez p1, :cond_39

    const/4 p1, 0x0

    .line 343
    :cond_39
    if-le p1, v1, :cond_3c

    move p1, v1

    .line 344
    :cond_3c
    if-ne p1, v4, :cond_3f

    return-void

    .line 345
    :cond_3f
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 346
    iget v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->turns:I

    add-int/2addr v0, v3

    iput v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->turns:I

    .line 347
    const/4 v3, 0x4

    if-lt v0, v3, :cond_53

    .line 348
    iput v2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->turns:I

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->rootView:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/news/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 351
    :cond_53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reader page y="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NEWS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    return-void

    .line 335
    :cond_76
    :goto_76
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 310
    :cond_5
    const-string v0, "head_battery_full"

    .line 312
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 313
    if-eqz v1, :cond_53

    .line 314
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 315
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 316
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 317
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 318
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 319
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 320
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 321
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 322
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 323
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 325
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 326
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 327
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 285
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->updateWifiIcon()V

    .line 286
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->updateBatteryIcon()V

    .line 287
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 291
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 293
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 294
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 295
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 296
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 297
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 298
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 299
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 300
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 301
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 304
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 305
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 306
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 16

    .line 69
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 70
    const-string p1, "activity_news_reader"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 71
    const-string v0, "TOLINO_NEWS"

    if-nez p1, :cond_18

    .line 72
    const-string p1, "activity_news_reader layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->finish()V

    .line 74
    return-void

    .line 76
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->setContentView(I)V

    .line 78
    const-string p1, "news_reader_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->rootView:Landroid/view/View;

    .line 79
    const-string p1, "news_reader_scroll"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    .line 80
    const-string p1, "news_reader_font"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->fontButton:Landroid/widget/ImageView;

    .line 81
    const-string p1, "news_reader_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 82
    const-string p1, "news_reader_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 83
    const-string p1, "news_reader_headline"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->headlineView:Landroid/widget/TextView;

    .line 84
    const-string p1, "news_reader_meta"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->metaView:Landroid/widget/TextView;

    .line 85
    const-string p1, "news_reader_body"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->bodyView:Landroid/widget/TextView;

    .line 86
    const-string p1, "news_reader_image"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->leadImage:Landroid/widget/ImageView;

    .line 87
    const-string p1, "news_reader_takeaways_box"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysBox:Landroid/widget/LinearLayout;

    .line 88
    const-string p1, "news_reader_takeaways"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysList:Landroid/widget/LinearLayout;

    .line 90
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 91
    const-string v1, "title"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 92
    const-string v2, "link"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->link:Ljava/lang/String;

    .line 93
    const-string v2, "source"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 94
    const-string v3, "feedTitle"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/ui/news/NewsReaderActivity;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 95
    const-string v4, "date"

    const-wide/16 v5, 0x0

    invoke-virtual {p1, v4, v5, v6}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    .line 96
    const-string v6, "image"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lde/telekom/epub/ui/news/NewsReaderActivity;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 97
    const-string v7, "body"

    invoke-virtual {p1, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lde/telekom/epub/ui/news/NewsReaderActivity;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 98
    const-string v8, "takeaways"

    invoke-virtual {p1, v8}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 100
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_10a

    move-object v2, v3

    .line 102
    :cond_10a
    const-string v3, "news_reader_back"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/news/NewsReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 103
    if-eqz v3, :cond_11e

    .line 104
    new-instance v8, Lde/telekom/epub/ui/news/NewsReaderActivity$1;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/news/NewsReaderActivity$1;-><init>(Lde/telekom/epub/ui/news/NewsReaderActivity;)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    :cond_11e
    invoke-static {v2}, Lde/telekom/epub/ui/news/NewsUi;->isKagiSource(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_126

    const-string v2, ""

    .line 114
    :cond_126
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->headlineView:Landroid/widget/TextView;

    if-eqz v3, :cond_12d

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    :cond_12d
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->metaView:Landroid/widget/TextView;

    const/16 v8, 0x8

    const/4 v9, 0x0

    if-eqz v3, :cond_178

    .line 117
    invoke-static {v4, v5}, Lde/telekom/epub/ui/news/NewsUi;->absoluteDate(J)Ljava/lang/String;

    move-result-object v3

    .line 119
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_15c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_15c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_164

    .line 120
    :cond_15c
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_163

    goto :goto_164

    .line 121
    :cond_163
    move-object v2, v3

    .line 122
    :goto_164
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->metaView:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->metaView:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_173

    const/4 v2, 0x0

    goto :goto_175

    :cond_173
    const/16 v2, 0x8

    :goto_175
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 126
    :cond_178
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysBox:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41800000    # 16.0f

    const/4 v4, 0x0

    if-eqz v2, :cond_217

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysList:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_217

    .line 127
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 128
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawayViews:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 129
    if-eqz p1, :cond_212

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_212

    .line 130
    const/4 v2, 0x3

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 131
    const/4 v5, 0x0

    :goto_19d
    if-ge v5, v2, :cond_200

    .line 132
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lde/telekom/epub/ui/news/NewsReaderActivity;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 133
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_1b0

    goto :goto_1fd

    .line 134
    :cond_1b0
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 135
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysList:Landroid/widget/LinearLayout;

    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v13

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ". "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    const/4 v10, 0x2

    invoke-virtual {v11, v10, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 137
    const/high16 v10, -0x1000000

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 138
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 139
    const/high16 v10, 0x3fa00000    # 1.25f

    invoke-virtual {v11, v4, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 140
    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {p0, v10}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v11, v9, v9, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 141
    iget-object v10, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysList:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    iget-object v10, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawayViews:Ljava/util/ArrayList;

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    :goto_1fd
    add-int/lit8 v5, v5, 0x1

    goto :goto_19d

    .line 144
    :cond_200
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysBox:Landroid/widget/LinearLayout;

    .line 145
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysList:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_20c

    const/4 v2, 0x0

    goto :goto_20e

    :cond_20c
    const/16 v2, 0x8

    .line 144
    :goto_20e
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 146
    goto :goto_217

    .line 147
    :cond_212
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->takeawaysBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 151
    :cond_217
    :goto_217
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->leadImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_23e

    .line 152
    instance-of v2, p1, Lde/telekom/epub/ui/news/RoundedImageView;

    if-eqz v2, :cond_226

    .line 153
    check-cast p1, Lde/telekom/epub/ui/news/RoundedImageView;

    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {p1, v3, v2}, Lde/telekom/epub/ui/news/RoundedImageView;->setAspectRatio(FF)V

    .line 155
    :cond_226
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_239

    .line 156
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->leadImage:Landroid/widget/ImageView;

    invoke-virtual {p1, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 157
    const/16 p1, 0x2d0

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->leadImage:Landroid/widget/ImageView;

    invoke-static {p0, v6, p1, v2}, Lde/telekom/epub/ui/news/ImageLoader;->load(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/ImageView;)V

    goto :goto_23e

    .line 159
    :cond_239
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->leadImage:Landroid/widget/ImageView;

    invoke-virtual {p1, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 163
    :cond_23e
    :goto_23e
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->bodyView:Landroid/widget/TextView;

    if-eqz p1, :cond_254

    .line 164
    sget-object v2, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 165
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->bodyView:Landroid/widget/TextView;

    const v2, 0x3fb9999a    # 1.45f

    invoke-virtual {p1, v4, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 166
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->bodyView:Landroid/widget/TextView;

    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    :cond_254
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->fontIndex(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I

    .line 170
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->applyFontSize()V

    .line 172
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->fontButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_269

    .line 173
    new-instance v2, Lde/telekom/epub/ui/news/NewsReaderActivity$2;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/news/NewsReaderActivity$2;-><init>(Lde/telekom/epub/ui/news/NewsReaderActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    :cond_269
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->touchSlop:I

    .line 185
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_27f

    .line 186
    new-instance v2, Lde/telekom/epub/ui/news/NewsReaderActivity$3;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/news/NewsReaderActivity$3;-><init>(Lde/telekom/epub/ui/news/NewsReaderActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 216
    :cond_27f
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsUi;->applyPureBlackText(Landroid/view/View;)V

    .line 218
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reader open "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 246
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_10

    .line 249
    :try_start_7
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 250
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 251
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 253
    :cond_10
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 238
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 239
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->applyLightButton()V

    .line 240
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->registerStatus()V

    .line 241
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->updateStatusIcons()V

    .line 242
    return-void
.end method
