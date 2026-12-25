.class final Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;
.super Ljava/lang/Object;
.source "HardcoverLoginDialog.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TOLINO_HARDCOVER"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private busy:Z

.field private dialog:Landroid/app/Dialog;

.field private done:Z

.field private final handler:Landroid/os/Handler;

.field private final onLoggedIn:Ljava/lang/Runnable;

.field private rootView:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 5

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->handler:Landroid/os/Handler;

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->busy:Z

    .line 32
    iput-boolean v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->done:Z

    .line 35
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    .line 36
    iput-object p2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->onLoggedIn:Ljava/lang/Runnable;

    .line 37
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dismiss()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->busy:Z

    return p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->busy:Z

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/app/Activity;
    .registers 1

    .line 23
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/view/View;
    .registers 1

    .line 23
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Landroid/view/View;)Landroid/view/View;
    .registers 2

    .line 23
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->done:Z

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Ljava/lang/Runnable;
    .registers 1

    .line 23
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->onLoggedIn:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/os/Handler;
    .registers 1

    .line 23
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private dismiss()V
    .registers 2

    .line 160
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 162
    :try_start_4
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 163
    return-void

    .line 164
    :catchall_8
    move-exception v0

    .line 167
    :cond_9
    return-void
.end method

.method private open()V
    .registers 8

    .line 45
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    const-string v1, "dialog_hardcover_login"

    const-string v2, "layout"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 46
    if-nez v0, :cond_d

    return-void

    .line 47
    :cond_d
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    .line 48
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    .line 49
    const-string v2, "hardcover_login_token"

    invoke-static {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 48
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 50
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    .line 51
    const-string v3, "hardcover_login_status"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 50
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 52
    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    iget-object v3, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    .line 53
    const-string v4, "hardcover_login_submit"

    invoke-static {v3, v4}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 52
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 54
    iget-object v3, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    iget-object v4, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    const-string v5, "hardcover_login_cancel"

    invoke-static {v4, v5}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 55
    iget-object v4, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    iget-object v5, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    const-string v6, "hardcover_login_close"

    invoke-static {v5, v6}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 57
    iget-object v5, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    invoke-static {v5}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->token(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 58
    if-eqz v0, :cond_75

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_75

    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 60
    :cond_75
    new-instance v5, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$1;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$1;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)V

    .line 66
    if-eqz v3, :cond_7f

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    :cond_7f
    if-eqz v4, :cond_84

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    :cond_84
    if-eqz v2, :cond_8e

    .line 69
    new-instance v3, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    :cond_8e
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    const v2, 0x1030073

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dialog:Landroid/app/Dialog;

    .line 135
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$3;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 145
    :try_start_b4
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 147
    if-eqz v0, :cond_e8

    .line 148
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 149
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 150
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;

    .line 151
    const/high16 v3, 0x42200000    # 40.0f

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->px(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    .line 152
    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V
    :try_end_e8
    .catchall {:try_start_b4 .. :try_end_e8} :catchall_e9

    .line 156
    :cond_e8
    goto :goto_102

    .line 154
    :catchall_e9
    move-exception v0

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "login dialog failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_HARDCOVER"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    :goto_102
    return-void
.end method

.method static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .line 40
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 41
    :cond_9
    new-instance v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-direct {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->open()V

    .line 42
    return-void

    .line 40
    :cond_12
    :goto_12
    return-void
.end method
