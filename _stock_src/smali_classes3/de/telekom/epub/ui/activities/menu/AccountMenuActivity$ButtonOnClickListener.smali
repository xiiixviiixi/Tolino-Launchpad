.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ButtonOnClickListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;)V
    .locals 0

    .line 319
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V
    .locals 0

    .line 319
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->resetSleepScreen()V

    return-void
.end method

.method private resetSleepScreen()V
    .locals 2

    .line 356
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 358
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V

    .line 365
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showLogoutDialog()V
    .locals 17

    move-object/from16 v0, p0

    .line 369
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const v2, 0x7f0e02d8

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 370
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const v3, 0x7f0e006b

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 371
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 372
    new-instance v11, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;

    invoke-direct {v11, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V

    .line 408
    iget-object v3, v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x0

    invoke-static/range {v3 .. v16}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/text/Spanned;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    .line 410
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 333
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->finish()V

    goto :goto_0

    .line 334
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->access$200(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 335
    new-instance p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;)V

    .line 336
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->access$400(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 337
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;->executeClickAction()V

    goto :goto_0

    .line 339
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->access$500(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 340
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 342
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->showLogoutDialog()V

    goto :goto_0

    .line 344
    :cond_2
    new-instance p1, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 345
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->executeClickAction()V

    goto :goto_0

    .line 348
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->access$600(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 349
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 350
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->startActivity(Landroid/content/Intent;)V

    :cond_4
    :goto_0
    return-void
.end method
