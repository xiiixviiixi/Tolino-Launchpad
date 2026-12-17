.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;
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
    name = "DictionaryMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 54
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 55
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->setResult(ILandroid/content/Intent;)V

    .line 58
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->finish()V

    goto :goto_0

    .line 59
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 60
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    const/16 v1, 0xc

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_2
    :goto_0
    return-void
.end method
