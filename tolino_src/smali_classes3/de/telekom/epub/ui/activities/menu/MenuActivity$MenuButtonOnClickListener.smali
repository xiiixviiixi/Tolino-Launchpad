.class Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;
.super Ljava/lang/Object;
.source "MenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/MenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuButtonOnClickListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener$StartSettingsAccountMenuActivity;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V
    .locals 0

    .line 120
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;Ljava/lang/Class;)V
    .locals 0

    .line 120
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    return-void
.end method

.method private startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V
    .locals 2

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1800(Lde/telekom/epub/ui/activities/menu/MenuActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 167
    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;->executeClickAction()V

    :cond_0
    return-void
.end method

.method private startActivity(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 172
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 173
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 132
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$600(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 133
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->finish()V

    goto/16 :goto_0

    .line 134
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$700(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    .line 135
    new-instance p1, Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V

    .line 136
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    goto/16 :goto_0

    .line 137
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$900(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 138
    new-instance p1, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener$StartSettingsAccountMenuActivity;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener$StartSettingsAccountMenuActivity;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V

    .line 139
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    goto/16 :goto_0

    .line 140
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 141
    const-class p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto/16 :goto_0

    .line 142
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 143
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto/16 :goto_0

    .line 144
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 145
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 147
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_6

    .line 148
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result p1

    xor-int/2addr p1, v2

    .line 149
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 150
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    goto :goto_0

    .line 151
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    if-ne p1, v0, :cond_8

    .line 152
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 153
    new-instance p1, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 154
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    goto :goto_0

    .line 156
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    new-instance v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1602(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    .line 157
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1702(Lde/telekom/epub/ui/activities/menu/MenuActivity;Z)Z

    .line 158
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    goto :goto_0

    .line 160
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-ne p1, v0, :cond_9

    .line 161
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    :cond_9
    :goto_0
    return-void
.end method
