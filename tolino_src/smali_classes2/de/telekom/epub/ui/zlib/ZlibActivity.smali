.class public final Lde/telekom/epub/ui/zlib/ZlibActivity;
.super Landroid/app/Activity;
.source "ZlibActivity.java"


# static fields
.field private static final PAGE_SIZE:I = 0x5

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_ZLIB"


# instance fields
.field private final actions:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private batteryIcon:Landroid/widget/ImageView;

.field private final books:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private bottomBar:Landroid/view/View;

.field private busyLogin:Z

.field private busySearch:Z

.field private destroyed:Z

.field private final downloading:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private emailInput:Landroid/widget/EditText;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private final handler:Landroid/os/Handler;

.field private lastQuery:Ljava/lang/String;

.field private listView:Landroid/widget/LinearLayout;

.field private loginButton:Landroid/widget/TextView;

.field private loginPanel:Landroid/view/View;

.field private loginStatus:Landroid/widget/TextView;

.field private nextButton:Landroid/view/View;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private passwordInput:Landroid/widget/EditText;

.field private prevButton:Landroid/view/View;

.field private rootView:Landroid/view/View;

.field private final saved:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private searchButton:Landroid/widget/TextView;

.field private searchInput:Landroid/widget/EditText;

.field private searchPanel:Landroid/view/View;

.field private searchStatus:Landroid/widget/TextView;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 39
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->handler:Landroid/os/Handler;

    .line 45
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->executor:Ljava/util/concurrent/ExecutorService;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;

    .line 74
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->downloading:Ljava/util/HashSet;

    .line 75
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->saved:Ljava/util/HashSet;

    .line 76
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->lastQuery:Ljava/lang/String;

    .line 77
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    .line 78
    iput v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->turns:I

    .line 79
    iput-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z

    .line 80
    iput-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busyLogin:Z

    .line 81
    iput-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busySearch:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->hideKeyboard()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/zlib/ZlibActivity;)Z
    .registers 1

    .line 39
    iget-boolean p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/zlib/ZlibActivity;I)V
    .registers 2

    .line 39
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$1102(Lde/telekom/epub/ui/zlib/ZlibActivity;Z)Z
    .registers 2

    .line 39
    iput-boolean p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busyLogin:Z

    return p1
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/EditText;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->passwordInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/os/Handler;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1702(Lde/telekom/epub/ui/zlib/ZlibActivity;Z)Z
    .registers 2

    .line 39
    iput-boolean p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busySearch:Z

    return p1
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/LinearLayout;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->renderPage()V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/zlib/ZlibActivity;Lorg/json/JSONObject;)V
    .registers 2

    .line 39
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->downloadBook(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/zlib/ZlibActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 39
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->updateAction(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashSet;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->downloading:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashSet;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->saved:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashMap;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/zlib/ZlibActivity;I)I
    .registers 2

    .line 39
    iput p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/EditText;
    .registers 1

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->refreshPanel()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->doLogin()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->doSearch()V

    return-void
.end method

.method private applyLightButton()V
    .registers 7

    .line 565
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 566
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

    .line 569
    goto :goto_36

    .line 567
    :catchall_1d
    move-exception v0

    .line 568
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_ZLIB"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    :goto_36
    return-void
.end method

.method private doLogin()V
    .registers 7

    .line 269
    iget-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busyLogin:Z

    if-nez v0, :cond_6d

    iget-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z

    if-eqz v0, :cond_9

    goto :goto_6d

    .line 270
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;

    const-string v1, ""

    if-nez v0, :cond_11

    move-object v0, v1

    goto :goto_1d

    :cond_11
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 271
    :goto_1d
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->passwordInput:Landroid/widget/EditText;

    if-nez v2, :cond_22

    goto :goto_2a

    :cond_22
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    :goto_2a
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_63

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_37

    goto :goto_63

    .line 276
    :cond_37
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->hideKeyboard()V

    .line 277
    const/4 v2, 0x1

    iput-boolean v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busyLogin:Z

    .line 278
    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginButton:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 279
    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;

    if-eqz v3, :cond_4c

    const-string v5, "Signing in..."

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    :cond_4c
    invoke-virtual {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 281
    new-instance v5, Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    invoke-direct {v5, p0, v3, v0, v1}, Lde/telekom/epub/ui/zlib/ZlibActivity$10;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v5}, Lde/telekom/epub/ui/zlib/ZlibActivity;->submit(Ljava/lang/Runnable;)Z

    move-result v0

    .line 320
    if-nez v0, :cond_62

    .line 321
    iput-boolean v4, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busyLogin:Z

    .line 322
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginButton:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 324
    :cond_62
    return-void

    .line 273
    :cond_63
    :goto_63
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_6c

    const-string v1, "Enter your email and password."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    :cond_6c
    return-void

    .line 269
    :cond_6d
    :goto_6d
    return-void
.end method

.method private doSearch()V
    .registers 6

    .line 327
    iget-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busySearch:Z

    if-nez v0, :cond_70

    iget-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z

    if-nez v0, :cond_70

    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->isSignedIn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_70

    .line 328
    :cond_f
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchInput:Landroid/widget/EditText;

    if-nez v0, :cond_16

    const-string v0, ""

    goto :goto_22

    :cond_16
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 329
    :goto_22
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_32

    .line 330
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_31

    const-string v1, "Enter a title or author."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    :cond_31
    return-void

    .line 333
    :cond_32
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->hideKeyboard()V

    .line 334
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busySearch:Z

    .line 335
    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->lastQuery:Ljava/lang/String;

    .line 336
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;

    if-eqz v2, :cond_43

    const-string v3, "Searching..."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    :cond_43
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    if-eqz v2, :cond_4c

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 338
    :cond_4c
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;

    if-eqz v2, :cond_53

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 339
    :cond_53
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchButton:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 340
    invoke-virtual {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 341
    new-instance v4, Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    invoke-direct {v4, p0, v2, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity$11;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/zlib/ZlibActivity;->submit(Ljava/lang/Runnable;)Z

    move-result v0

    .line 396
    if-nez v0, :cond_6f

    .line 397
    iput-boolean v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->busySearch:Z

    .line 398
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchButton:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 400
    :cond_6f
    return-void

    .line 327
    :cond_70
    :goto_70
    return-void
.end method

.method private downloadBook(Lorg/json/JSONObject;)V
    .registers 10

    .line 480
    iget-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 481
    :cond_5
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_5f

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->downloading:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_5f

    .line 483
    :cond_1c
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->downloading:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 484
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;

    const-string v2, "0%"

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 485
    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->updateAction(Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    const-string v1, "title"

    const-string v2, "book"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 487
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;

    if-eqz v1, :cond_3c

    const-string v2, "Fetching download link..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 488
    :cond_3c
    invoke-virtual {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 489
    new-instance v1, Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    move-object v2, v1

    move-object v3, p0

    move-object v5, p1

    move-object v6, v0

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/zlib/ZlibActivity$13;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->submit(Ljava/lang/Runnable;)Z

    move-result p1

    .line 546
    if-nez p1, :cond_5e

    .line 547
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->downloading:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 548
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    const-string p1, "DOWNLOAD"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->updateAction(Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    :cond_5e
    return-void

    .line 482
    :cond_5f
    :goto_5f
    return-void
.end method

.method private hideKeyboard()V
    .registers 4

    .line 555
    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 556
    if-nez v0, :cond_7

    return-void

    .line 557
    :cond_7
    const-string v1, "input_method"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 558
    if-eqz v1, :cond_19

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    .line 560
    :cond_19
    goto :goto_1b

    .line 559
    :catchall_1a
    move-exception v0

    .line 561
    :goto_1b
    return-void
.end method

.method private pageCount()I
    .registers 3

    .line 403
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private refreshPanel()V
    .registers 6

    .line 256
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->isSignedIn(Landroid/content/Context;)Z

    move-result v0

    .line 257
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginPanel:Landroid/view/View;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_14

    if-eqz v0, :cond_10

    const/16 v4, 0x8

    goto :goto_11

    :cond_10
    const/4 v4, 0x0

    :goto_11
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 258
    :cond_14
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchPanel:Landroid/view/View;

    if-eqz v1, :cond_1e

    if-eqz v0, :cond_1b

    const/4 v2, 0x0

    :cond_1b
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 259
    :cond_1e
    if-eqz v0, :cond_3e

    .line 260
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_53

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;

    const-string v1, "Search for a book to download to /storage/sdcard1/Books."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_53

    .line 263
    :cond_3e
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_53

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;

    const-string v1, "Use your own Z-Library account. Wi-Fi is needed."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    :cond_53
    :goto_53
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 573
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 574
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$14;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$14;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 581
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 582
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 583
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 584
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 585
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 586
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 589
    goto :goto_44

    .line 587
    :catchall_2b
    move-exception v0

    .line 588
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_ZLIB"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    :goto_44
    return-void
.end method

.method private renderPage()V
    .registers 16

    .line 417
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 418
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 419
    if-nez v0, :cond_1c

    .line 420
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 421
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;

    if-eqz v0, :cond_1b

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 422
    :cond_1b
    return-void

    .line 424
    :cond_1c
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->pageCount()I

    move-result v1

    .line 425
    iget v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    if-lt v2, v1, :cond_28

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    .line 426
    :cond_28
    iget v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    const/4 v3, 0x0

    if-gez v2, :cond_2f

    iput v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    .line 427
    :cond_2f
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 428
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 429
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;

    if-eqz v2, :cond_40

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 430
    :cond_40
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->pageLabel:Landroid/widget/TextView;

    const/4 v4, 0x1

    if-eqz v2, :cond_62

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    :cond_62
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->prevButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    if-lez v5, :cond_6a

    const/4 v5, 0x1

    goto :goto_6b

    :cond_6a
    const/4 v5, 0x0

    :goto_6b
    invoke-static {v2, v5}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 432
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->nextButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    sub-int/2addr v1, v4

    if-ge v5, v1, :cond_76

    goto :goto_77

    :cond_76
    const/4 v4, 0x0

    :goto_77
    invoke-static {v2, v4}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 433
    const-string v1, "zlib_book_row"

    const-string v2, "layout"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/zlib/ZlibUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 434
    if-nez v1, :cond_85

    return-void

    .line 435
    :cond_85
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 436
    iget v4, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    mul-int/lit8 v4, v4, 0x5

    .line 437
    add-int/lit8 v5, v4, 0x5

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 438
    nop

    :goto_94
    if-ge v4, v0, :cond_15f

    .line 439
    iget-object v5, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 440
    iget-object v6, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v6, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v6

    .line 441
    const-string v7, "zlib_row_title"

    invoke-static {p0, v7}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 442
    const-string v8, "zlib_row_author"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 443
    const-string v9, "zlib_row_action"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 444
    if-eqz v7, :cond_d5

    const-string v10, "title"

    const-string v11, "Unknown Title"

    invoke-virtual {v5, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 445
    :cond_d5
    const-string v7, ""

    if-eqz v8, :cond_129

    .line 446
    const-string v10, "author"

    const-string v11, "Unknown Author"

    invoke-virtual {v5, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 447
    const-string v11, "extension"

    invoke-virtual {v5, v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 448
    const-string v12, "N/A"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_f0

    move-object v11, v7

    .line 449
    :cond_f0
    const-string v13, "filesizeString"

    invoke-virtual {v5, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 450
    invoke-virtual {v13, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_fd

    move-object v13, v7

    .line 451
    :cond_fd
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 452
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v10

    const-string v14, "  \u00b7  "

    if-lez v10, :cond_115

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v11}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    :cond_115
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_122

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    :cond_122
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 456
    :cond_129
    const-string v8, "id"

    invoke-virtual {v5, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 457
    iget-object v8, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 458
    if-nez v8, :cond_146

    iget-object v8, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->saved:Ljava/util/HashSet;

    invoke-virtual {v8, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_144

    const-string v8, "SAVED"

    goto :goto_146

    :cond_144
    const-string v8, "DOWNLOAD"

    .line 459
    :cond_146
    :goto_146
    if-eqz v9, :cond_14e

    .line 460
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 463
    :cond_14e
    new-instance v7, Lde/telekom/epub/ui/zlib/ZlibActivity$12;

    invoke-direct {v7, p0, v5}, Lde/telekom/epub/ui/zlib/ZlibActivity$12;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 469
    iget-object v5, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 438
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_94

    .line 471
    :cond_15f
    return-void
.end method

.method private submit(Ljava/lang/Runnable;)Z
    .registers 4

    .line 246
    iget-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 248
    :cond_6
    :try_start_6
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_d

    .line 249
    const/4 p1, 0x1

    return p1

    .line 250
    :catchall_d
    move-exception p1

    .line 251
    return v1
.end method

.method private turn(I)V
    .registers 4

    .line 407
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->pageCount()I

    move-result v0

    .line 408
    iget v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    add-int/2addr v1, p1

    .line 409
    if-ltz v1, :cond_25

    if-lt v1, v0, :cond_c

    goto :goto_25

    .line 410
    :cond_c
    iput v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I

    .line 411
    iget p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->turns:I

    .line 412
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->renderPage()V

    .line 413
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-static {p1, v0}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V

    .line 414
    return-void

    .line 409
    :cond_25
    :goto_25
    return-void
.end method

.method private updateAction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 474
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 475
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 476
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_12

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    :cond_12
    return-void
.end method

.method private updateStatusIcons()V
    .registers 8

    .line 593
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->wifiIcon:Landroid/widget/ImageView;

    const-string v1, "drawable"

    if-eqz v0, :cond_4d

    .line 594
    const-string v0, "head_wifi_disconnected"

    .line 596
    :try_start_8
    const-string v2, "wifi"

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    .line 597
    if-eqz v2, :cond_40

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v3

    if-eqz v3, :cond_40

    .line 598
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    .line 599
    if-eqz v2, :cond_40

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_40

    .line 600
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v2

    .line 601
    const/16 v3, -0x3c

    if-lt v2, v3, :cond_30

    const-string v0, "head_wifi_full"

    goto :goto_40

    .line 602
    :cond_30
    const/16 v3, -0x46

    if-lt v2, v3, :cond_37

    const-string v0, "head_wifi_high"

    goto :goto_40

    .line 603
    :cond_37
    const/16 v3, -0x50

    if-lt v2, v3, :cond_3e

    const-string v0, "head_wifi_low"

    goto :goto_40

    .line 604
    :cond_3e
    const-string v0, "head_wifi_zero"
    :try_end_40
    .catchall {:try_start_8 .. :try_end_40} :catchall_41

    .line 608
    :cond_40
    :goto_40
    goto :goto_42

    .line 607
    :catchall_41
    move-exception v2

    .line 609
    :goto_42
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 610
    if-eqz v0, :cond_4d

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 612
    :cond_4d
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->batteryIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_aa

    .line 613
    const-string v0, "head_battery_full"

    .line 615
    :try_start_53
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v2

    .line 616
    if-eqz v2, :cond_9d

    .line 617
    const-string v3, "status"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 618
    const-string v5, "level"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 619
    const-string v5, "scale"

    const/16 v6, 0x64

    invoke-virtual {v2, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 620
    if-gtz v2, :cond_7a

    const/16 v2, 0x64

    .line 621
    :cond_7a
    mul-int/lit8 v4, v4, 0x64

    div-int/2addr v4, v2

    .line 622
    const/4 v2, 0x2

    if-ne v3, v2, :cond_83

    const-string v0, "head_battery_charging"

    goto :goto_9d

    .line 623
    :cond_83
    const/4 v2, 0x5

    if-gt v4, v2, :cond_89

    const-string v0, "head_battery_empty"

    goto :goto_9d

    .line 624
    :cond_89
    const/16 v2, 0x14

    if-gt v4, v2, :cond_90

    const-string v0, "head_battery_low"

    goto :goto_9d

    .line 625
    :cond_90
    const/16 v2, 0x32

    if-gt v4, v2, :cond_97

    const-string v0, "head_battery_medium1"

    goto :goto_9d

    .line 626
    :cond_97
    const/16 v2, 0x5a

    if-gt v4, v2, :cond_9d

    const-string v0, "head_battery_medium2"
    :try_end_9d
    .catchall {:try_start_53 .. :try_end_9d} :catchall_9e

    .line 629
    :cond_9d
    :goto_9d
    goto :goto_9f

    .line 628
    :catchall_9e
    move-exception v2

    .line 630
    :goto_9f
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 631
    if-eqz v0, :cond_aa

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 633
    :cond_aa
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 85
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 86
    const-string p1, "activity_zlib"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/zlib/ZlibUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 87
    if-nez p1, :cond_18

    .line 88
    const-string p1, "TOLINO_ZLIB"

    const-string v0, "activity_zlib layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-virtual {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->finish()V

    .line 90
    return-void

    .line 92
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->setContentView(I)V

    .line 94
    const-string p1, "zlib_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;

    .line 95
    const-string p1, "zlib_login_panel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginPanel:Landroid/view/View;

    .line 96
    const-string p1, "zlib_search_panel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchPanel:Landroid/view/View;

    .line 97
    const-string p1, "zlib_login_email"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;

    .line 98
    const-string p1, "zlib_login_password"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->passwordInput:Landroid/widget/EditText;

    .line 99
    const-string p1, "zlib_login_button"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginButton:Landroid/widget/TextView;

    .line 100
    const-string p1, "zlib_login_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;

    .line 101
    const-string p1, "zlib_search_input"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchInput:Landroid/widget/EditText;

    .line 102
    const-string p1, "zlib_search_button"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchButton:Landroid/widget/TextView;

    .line 103
    const-string p1, "zlib_search_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;

    .line 104
    const-string p1, "zlib_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;

    .line 105
    const-string p1, "zlib_bottom"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;

    .line 106
    const-string p1, "zlib_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->prevButton:Landroid/view/View;

    .line 107
    const-string p1, "zlib_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->nextButton:Landroid/view/View;

    .line 108
    const-string p1, "zlib_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->pageLabel:Landroid/widget/TextView;

    .line 109
    const-string p1, "zlib_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 110
    const-string p1, "zlib_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 112
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->passwordInput:Landroid/widget/EditText;

    if-eqz p1, :cond_106

    .line 113
    const/16 v0, 0x81

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 116
    :cond_106
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;

    if-eqz p1, :cond_10f

    .line 117
    const/16 v0, 0x21

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 120
    :cond_10f
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->email(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;

    if-eqz v0, :cond_122

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_122

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 123
    :cond_122
    const-string p1, "zlib_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 124
    if-eqz p1, :cond_136

    .line 125
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$2;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    :cond_136
    const-string p1, "zlib_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 133
    if-eqz p1, :cond_14a

    .line 134
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$3;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    :cond_14a
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->loginButton:Landroid/widget/TextView;

    if-eqz p1, :cond_156

    .line 156
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$4;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    :cond_156
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->passwordInput:Landroid/widget/EditText;

    if-eqz p1, :cond_162

    .line 164
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$5;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 176
    :cond_162
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchButton:Landroid/widget/TextView;

    if-eqz p1, :cond_16e

    .line 177
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$6;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    :cond_16e
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->searchInput:Landroid/widget/EditText;

    if-eqz p1, :cond_17a

    .line 185
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$7;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 197
    :cond_17a
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_186

    .line 198
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$8;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    :cond_186
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_192

    .line 206
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$9;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    :cond_192
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->refreshPanel()V

    .line 214
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 239
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 242
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 243
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 227
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 228
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_f

    .line 230
    :try_start_7
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    .line 232
    goto :goto_c

    .line 231
    :catchall_b
    move-exception v0

    .line 233
    :goto_c
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 235
    :cond_f
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 218
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 219
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->applyLightButton()V

    .line 220
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->registerStatus()V

    .line 221
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->updateStatusIcons()V

    .line 222
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->refreshPanel()V

    .line 223
    return-void
.end method
