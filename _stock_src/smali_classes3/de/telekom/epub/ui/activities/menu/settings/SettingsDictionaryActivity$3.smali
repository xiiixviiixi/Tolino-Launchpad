.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$3;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initDictionaryTabs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 348
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$2002(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Z)Z

    .line 349
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$2000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Z

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$2100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Z)V

    return-void
.end method
