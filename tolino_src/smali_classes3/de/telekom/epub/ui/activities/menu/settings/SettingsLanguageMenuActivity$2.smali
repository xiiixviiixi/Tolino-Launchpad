.class Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$2;
.super Ljava/lang/Object;
.source "SettingsLanguageMenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->addDictionaryView(Lde/telekom/epub/ui/views/PagingView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 206
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 207
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
