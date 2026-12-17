.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryDeletionActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 88
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 89
    new-instance p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;)V

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
