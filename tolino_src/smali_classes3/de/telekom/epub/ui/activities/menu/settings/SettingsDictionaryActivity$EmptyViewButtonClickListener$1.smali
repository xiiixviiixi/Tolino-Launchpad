.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
