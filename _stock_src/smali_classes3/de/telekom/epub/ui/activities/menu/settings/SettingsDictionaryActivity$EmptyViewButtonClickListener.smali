.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EmptyViewButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 101
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    new-instance v4, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;)V

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    goto :goto_0

    .line 118
    :cond_0
    new-instance p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;)V

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Landroid/content/DialogInterface$OnClickListener;)V

    :goto_0
    return-void
.end method
