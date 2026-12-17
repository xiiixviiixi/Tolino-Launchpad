.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryDeletionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 154
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
