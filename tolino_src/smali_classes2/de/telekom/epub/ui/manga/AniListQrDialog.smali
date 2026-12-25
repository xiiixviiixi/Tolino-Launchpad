.class final Lde/telekom/epub/ui/manga/AniListQrDialog;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TOLINO_ANILIST"

.field private static final WAIT_HINT:Ljava/lang/String; = "Scan the QR code, or open the address on a phone or PC on the same Wi-Fi. It works for 5 minutes."


# instance fields
.field private final activity:Landroid/app/Activity;

.field private destroyed:Z

.field private dialog:Landroid/app/Dialog;

.field private final handler:Landroid/os/Handler;

.field private hintView:Landroid/widget/TextView;

.field private final onChanged:Ljava/lang/Runnable;

.field private qrView:Landroid/widget/ImageView;

.field private rootView:Landroid/view/View;

.field private session:Lde/telekom/epub/ui/manga/AniListAuth$Session;

.field private sessionGen:I

.field private statusView:Landroid/widget/TextView;

.field private urlView:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 5

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;

    .line 37
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I

    .line 38
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z

    .line 41
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    .line 42
    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->onChanged:Ljava/lang/Runnable;

    .line 43
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/AniListQrDialog;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->dismiss()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/AniListQrDialog;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->handleDismiss()V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/AniListQrDialog;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->notifyChanged()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/view/View;
    .registers 1

    .line 20
    iget-object p0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Z
    .registers 1

    .line 20
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/AniListQrDialog;)I
    .registers 1

    .line 20
    iget p0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;
    .registers 1

    .line 20
    iget-object p0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->showQr(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->setHint(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/AniListQrDialog;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/os/Handler;
    .registers 1

    .line 20
    iget-object p0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/manga/AniListQrDialog;Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$Session;
    .registers 2

    .line 20
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->session:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    return-object p1
.end method

.method private dismiss()V
    .registers 2

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 278
    :try_start_4
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 279
    return-void

    .line 280
    :catchall_8
    move-exception v0

    .line 283
    :cond_9
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->handleDismiss()V

    .line 284
    return-void
.end method

.method private handleDismiss()V
    .registers 2

    .line 287
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 288
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z

    .line 289
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->stopSession()V

    .line 290
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->notifyChanged()V

    .line 291
    return-void
.end method

.method private notifyChanged()V
    .registers 2

    .line 268
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->onChanged:Ljava/lang/Runnable;

    if-nez v0, :cond_5

    return-void

    .line 270
    :cond_5
    :try_start_5
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 272
    goto :goto_a

    .line 271
    :catchall_9
    move-exception v0

    .line 273
    :goto_a
    return-void
.end method

.method private open()V
    .registers 6

    .line 51
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 52
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    const-string v1, "dialog_anilist_qr"

    const-string v2, "layout"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 53
    const-string v1, "TOLINO_ANILIST"

    if-nez v0, :cond_19

    .line 54
    const-string v0, "dialog_anilist_qr layout missing"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    return-void

    .line 57
    :cond_19
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    .line 58
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    const-string v3, "anilist_qr_status"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    const-string v3, "anilist_qr_image"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->qrView:Landroid/widget/ImageView;

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    const-string v3, "anilist_qr_url"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->urlView:Landroid/widget/TextView;

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    const-string v3, "anilist_qr_hint"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->hintView:Landroid/widget/TextView;

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    const-string v3, "anilist_qr_close"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 63
    if-eqz v0, :cond_84

    .line 64
    new-instance v2, Lde/telekom/epub/ui/manga/AniListQrDialog$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/AniListQrDialog$1;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    :cond_84
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    const v3, 0x1030073

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->dialog:Landroid/app/Dialog;

    .line 73
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->dialog:Landroid/app/Dialog;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->dialog:Landroid/app/Dialog;

    new-instance v3, Lde/telekom/epub/ui/manga/AniListQrDialog$2;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/manga/AniListQrDialog$2;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 83
    :try_start_ab
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 85
    if-eqz v0, :cond_de

    .line 86
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 87
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/view/Window;->setGravity(I)V

    .line 88
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    .line 89
    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v2, v3

    .line 90
    const/4 v3, -0x2

    invoke-virtual {v0, v2, v3}, Landroid/view/Window;->setLayout(II)V
    :try_end_de
    .catchall {:try_start_ab .. :try_end_de} :catchall_e3

    .line 95
    :cond_de
    nop

    .line 96
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->startLogin()V

    .line 97
    return-void

    .line 92
    :catchall_e3
    move-exception v0

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AniList QR dialog show failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    return-void
.end method

.method private refreshScreen()V
    .registers 3

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 259
    :cond_5
    new-instance v1, Lde/telekom/epub/ui/manga/AniListQrDialog$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/AniListQrDialog$4;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 265
    return-void
.end method

.method private setHint(Ljava/lang/String;)V
    .registers 3

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->hintView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 241
    :cond_5
    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_19

    .line 242
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->hintView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    iget-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->hintView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_27

    .line 245
    :cond_19
    iget-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->hintView:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->hintView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 248
    :goto_27
    return-void
.end method

.method static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .line 46
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 47
    :cond_9
    new-instance v0, Lde/telekom/epub/ui/manga/AniListQrDialog;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-direct {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->open()V

    .line 48
    return-void

    .line 46
    :cond_12
    :goto_12
    return-void
.end method

.method private showMessage(Ljava/lang/String;)V
    .registers 3

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    :cond_7
    const-string p1, ""

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->showQr(Ljava/lang/String;)V

    .line 207
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->setHint(Ljava/lang/String;)V

    .line 208
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V

    .line 209
    return-void
.end method

.method private showQr(Ljava/lang/String;)V
    .registers 9

    .line 212
    const/4 v0, 0x0

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b

    const/4 v1, 0x1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    .line 213
    :goto_c
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->qrView:Landroid/widget/ImageView;

    const/16 v3, 0x8

    if-eqz v2, :cond_4e

    .line 214
    const/4 v4, 0x0

    if-eqz v1, :cond_46

    .line 216
    :try_start_15
    invoke-static {p1, v3}, Lde/telekom/epub/ui/manga/AniListQr;->render(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 217
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->qrView:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_21
    .catchall {:try_start_15 .. :try_end_21} :catchall_22

    goto :goto_45

    .line 218
    :catchall_22
    move-exception v2

    .line 219
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AniList QR render failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "TOLINO_ANILIST"

    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->qrView:Landroid/widget/ImageView;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 221
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->qrView:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 222
    :goto_45
    goto :goto_4e

    .line 224
    :cond_46
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 225
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->qrView:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 228
    :cond_4e
    :goto_4e
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->urlView:Landroid/widget/TextView;

    if-eqz v2, :cond_67

    .line 229
    if-eqz v1, :cond_5d

    .line 230
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 231
    iget-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->urlView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_67

    .line 233
    :cond_5d
    const-string p1, ""

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->urlView:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 237
    :cond_67
    :goto_67
    return-void
.end method

.method private startLogin()V
    .registers 4

    .line 100
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 101
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->stopSession()V

    .line 102
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->clientId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_18

    .line 103
    const-string v0, "AniList Client ID is not set. Close this popup and add the public Client ID."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->showMessage(Ljava/lang/String;)V

    .line 104
    return-void

    .line 106
    :cond_18
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;

    if-eqz v0, :cond_21

    const-string v1, "Starting phone page..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :cond_21
    const-string v0, ""

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->showQr(Ljava/lang/String;)V

    .line 108
    const-string v0, "Preparing the local page for your phone or PC."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->setHint(Ljava/lang/String;)V

    .line 109
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V

    .line 111
    iget v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I

    .line 112
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/AniListQrDialog$3;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog;I)V

    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/AniListAuth;->startLogin(Landroid/content/Context;Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;)Lde/telekom/epub/ui/manga/AniListAuth$Session;

    move-result-object v0

    .line 201
    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->session:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    .line 202
    return-void
.end method

.method private stopSession()V
    .registers 3

    .line 251
    iget v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I

    .line 252
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->session:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    .line 253
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog;->session:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    .line 254
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->stop()V

    .line 255
    :cond_10
    return-void
.end method
