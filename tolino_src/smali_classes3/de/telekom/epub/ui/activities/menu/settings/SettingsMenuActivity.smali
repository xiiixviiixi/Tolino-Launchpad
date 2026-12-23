.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsMenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;
    }
.end annotation


# static fields
.field public static settingsMenu:Z = false


# instance fields
.field private buttonAdvanced:Landroid/widget/LinearLayout;

.field private buttonCloseMenu:Landroid/view/View;

.field private buttonLanguage:Landroid/widget/LinearLayout;

.field private buttonLight:Landroid/widget/LinearLayout;

.field private buttonPageButtons:Landroid/widget/LinearLayout;

.field private buttonPin:Landroid/widget/LinearLayout;

.field private buttonReading:Landroid/widget/LinearLayout;

.field private buttonTime:Landroid/widget/LinearLayout;

.field private buttonWireless:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/view/View;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonCloseMenu:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonWireless:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonReading:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonPageButtons:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonLanguage:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonLight:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonPin:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonTime:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonAdvanced:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private initCommonViews()V
    .locals 4

    const v0, 0x7f0800b9

    .line 90
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 91
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e04d5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$1;)V

    const v1, 0x7f0800ba

    .line 95
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonCloseMenu:Landroid/view/View;

    .line 96
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonCloseMenu:Landroid/view/View;

    const v2, 0x7f060108

    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v1, 0x7f080437

    .line 99
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonWireless:Landroid/widget/LinearLayout;

    .line 100
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805bf

    .line 102
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonReading:Landroid/widget/LinearLayout;

    .line 103
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805bd

    .line 105
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonPageButtons:Landroid/widget/LinearLayout;

    .line 106
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 108
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonPageButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    const v1, 0x7f0805bb

    .line 111
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonLanguage:Landroid/widget/LinearLayout;

    .line 112
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805bc

    .line 114
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonLight:Landroid/widget/LinearLayout;

    .line 115
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v1

    const/16 v3, 0x8

    if-nez v1, :cond_1

    .line 117
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonLight:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    const v1, 0x7f0805be

    .line 120
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonPin:Landroid/widget/LinearLayout;

    .line 121
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805c0

    .line 123
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonTime:Landroid/widget/LinearLayout;

    .line 124
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805b8

    .line 126
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonAdvanced:Landroid/widget/LinearLayout;

    .line 127
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    invoke-static {v2}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonWireless:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->buttonPin:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 133
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->initLanguageMenuOption()V

    const-string v1, "settings_menu_activity_appearance_button"
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindSettingsRow(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private initLanguageMenuOption()V
    .locals 5

    const v0, 0x7f0805ba

    .line 142
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 144
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x7f0e0510

    if-eqz v1, :cond_0

    .line 145
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "/ "

    const-string v3, ""

    .line 146
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const v1, 0x7f0e050f

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 149
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v4

    .line 148
    invoke-virtual {p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 151
    :goto_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0805b7

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 160
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0124

    .line 161
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->setContentView(I)V

    .line 162
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->initCommonViews()V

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
