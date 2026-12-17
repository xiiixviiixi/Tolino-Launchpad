.class public Lde/telekom/epub/ui/activities/UserInformationActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "UserInformationActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;,
        Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;
    }
.end annotation


# instance fields
.field private closeButton:Landroid/view/View;

.field private headline:Ljava/lang/String;

.field private message:Ljava/lang/String;

.field private messageArray:[Ljava/lang/String;

.field private negativeAction:Ljava/lang/String;

.field private negativeButton:Lde/telekom/epub/ui/views/TelekomButton;

.field private negativeButtonText:Ljava/lang/String;

.field private positiveAction:Ljava/lang/String;

.field private positiveButton:Lde/telekom/epub/ui/views/TelekomButton;

.field private positiveButtonText:Ljava/lang/String;

.field private resellerLogo:Landroid/widget/ImageView;

.field private resellerName:Landroid/widget/TextView;

.field private showSkotiInfos:Z

.field private title:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 132
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->showSkotiInfos:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/UserInformationActivity;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->showSkotiInfos:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->url:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/UserInformationActivity;)Lde/telekom/epub/ui/views/TelekomButton;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeButton:Lde/telekom/epub/ui/views/TelekomButton;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeAction:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/UserInformationActivity;)Lde/telekom/epub/ui/views/TelekomButton;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveButton:Lde/telekom/epub/ui/views/TelekomButton;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveAction:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/TextView;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerName:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerLogo:Landroid/widget/ImageView;

    return-object p0
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 2

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    const-string v1, "de.telekom.epub.intent.EXTRA_BOOLEAN_SHOW_SKOTI_INFOS"

    .line 145
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->showSkotiInfos:Z

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_TITLE"

    .line 146
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->title:Ljava/lang/String;

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_HEADLINE"

    .line 147
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->headline:Ljava/lang/String;

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_POSITIVE_BUTTON_TEXT"

    .line 148
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveButtonText:Ljava/lang/String;

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_NEGATIVE_BUTTON_TEXT"

    .line 149
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeButtonText:Ljava/lang/String;

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_POSITIVE_BUTTON_ACTION"

    .line 151
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveAction:Ljava/lang/String;

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_NEGATIVE_BUTTON_ACTION"

    .line 152
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeAction:Ljava/lang/String;

    .line 154
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->showSkotiInfos:Z

    if-nez v0, :cond_1

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_MESSAGE"

    .line 155
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->message:Ljava/lang/String;

    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_MESSAGE_ARRAY"

    .line 156
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->messageArray:[Ljava/lang/String;

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveAction:Ljava/lang/String;

    const-string v1, "de.telekom.epub.intent.ACTION_USER_INFORMATION_ACTIVITY_OPEN_SHOP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeAction:Ljava/lang/String;

    .line 159
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "de.telekom.epub.intent.EXTRA_USER_INFORMATION_START_SHOP_URL"

    .line 160
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->url:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method private initCommonViews()V
    .locals 11

    const v0, 0x7f0800b9

    .line 171
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 172
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080695

    .line 174
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 175
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->headline:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->showSkotiInfos:Z

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-nez v0, :cond_3

    const v0, 0x7f080696

    .line 178
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 179
    iget-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->message:Ljava/lang/String;

    if-eqz v5, :cond_0

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 180
    iget-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->message:Ljava/lang/String;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 183
    :cond_0
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    const v0, 0x7f080697

    .line 186
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 187
    iget-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->messageArray:[Ljava/lang/String;

    if-eqz v5, :cond_2

    array-length v5, v5

    if-lez v5, :cond_2

    .line 188
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 189
    iget-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->messageArray:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_1

    aget-object v8, v5, v7

    .line 190
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v9

    const v10, 0x7f0b0029

    invoke-virtual {v9, v10, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v9

    const v10, 0x7f080085

    .line 191
    invoke-virtual {v9, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 192
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 195
    :cond_1
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_2

    .line 197
    :cond_2
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 204
    :cond_3
    :goto_2
    new-instance v0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/UserInformationActivity;Lde/telekom/epub/ui/activities/UserInformationActivity$1;)V

    const v5, 0x7f0800ba

    .line 206
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->closeButton:Landroid/view/View;

    .line 207
    invoke-virtual {v5, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    iget-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->closeButton:Landroid/view/View;

    const v6, 0x7f060108

    invoke-static {p0, v5, v6}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v5, 0x7f080698

    .line 210
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeButton:Lde/telekom/epub/ui/views/TelekomButton;

    .line 211
    iget-object v6, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeButtonText:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->negativeButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v5, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v5, 0x7f080699

    .line 214
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveButton:Lde/telekom/epub/ui/views/TelekomButton;

    .line 215
    iget-object v6, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveButtonText:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 216
    iget-object v5, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->positiveButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v5, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08069b

    .line 218
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerName:Landroid/widget/TextView;

    const v0, 0x7f08069a

    .line 219
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerLogo:Landroid/widget/ImageView;

    .line 221
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 222
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 223
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v5

    .line 224
    iget-object v6, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerName:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlResellerLogo()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 226
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 227
    new-instance v1, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/UserInformationActivity;Lde/telekom/epub/ui/activities/UserInformationActivity$1;)V

    invoke-static {v1, v0}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    .line 229
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerName:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 230
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    .line 232
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerName:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 233
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_3
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080694

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 243
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0145

    .line 244
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->setContentView(I)V

    .line 245
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->handleIntent(Landroid/content/Intent;)V

    .line 246
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->initCommonViews()V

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
