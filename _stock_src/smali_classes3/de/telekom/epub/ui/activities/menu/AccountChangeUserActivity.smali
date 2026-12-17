.class public Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "AccountChangeUserActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method private initCommenViews()V
    .locals 10

    const v0, 0x7f0800b9

    .line 41
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0441

    .line 42
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 44
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 45
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 52
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v0, 0x7f080042

    .line 54
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 55
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020008

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f080031

    .line 66
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 67
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const v2, 0x7f0e009e

    .line 68
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 69
    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    const v5, 0x7f080085

    const/4 v6, 0x0

    const v7, 0x7f0b0029

    if-ge v4, v3, :cond_0

    aget-object v8, v0, v4

    const-string v9, "${CLOUD_NAME}"

    .line 70
    invoke-virtual {v8, v9, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    .line 71
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v9

    invoke-virtual {v9, v7, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 72
    invoke-virtual {v6, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 75
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->getAdobeId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 76
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 77
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0, v7, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 78
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v2

    .line 79
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0e043f

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "${PRODUCT_NAME}"

    .line 80
    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 82
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080041

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 90
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b001e

    .line 91
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->setContentView(I)V

    .line 92
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->initCommenViews()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
