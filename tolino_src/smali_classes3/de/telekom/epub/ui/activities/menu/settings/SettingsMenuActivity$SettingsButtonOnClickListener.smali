.class Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;
.super Ljava/lang/Object;
.source "SettingsMenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$1;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)V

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

    .line 54
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 55
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startActivity(Ljava/lang/Class;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;I)V"
        }
    .end annotation

    .line 59
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    const-string p1, "de.telekom.epub.intent.EXTRA_DEVICE_SETTING_SHOW_OPTION_SET"

    .line 61
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 63
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 31
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 32
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->finish()V

    goto/16 :goto_0

    .line 33
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 34
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 35
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 36
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 37
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 38
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 39
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 40
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 41
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_5

    const/4 p1, 0x1

    .line 42
    sput-boolean p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->settingsMenu:Z

    .line 43
    const-class p1, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 44
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_6

    .line 45
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 46
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_7

    .line 47
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 48
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_8

    .line 49
    const-class p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    :cond_8
    :goto_0
    return-void
.end method
