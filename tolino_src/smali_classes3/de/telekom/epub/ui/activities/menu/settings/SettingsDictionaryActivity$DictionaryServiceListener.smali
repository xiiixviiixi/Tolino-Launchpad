.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DictionaryServiceListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 72
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
