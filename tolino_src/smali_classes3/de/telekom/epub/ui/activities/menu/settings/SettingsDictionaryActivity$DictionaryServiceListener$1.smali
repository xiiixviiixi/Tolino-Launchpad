.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->hideProgressDialog()V

    return-void
.end method
