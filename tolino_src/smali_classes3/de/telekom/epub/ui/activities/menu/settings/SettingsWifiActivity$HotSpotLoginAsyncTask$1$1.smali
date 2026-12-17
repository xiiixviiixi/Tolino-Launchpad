.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1$1;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 281
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    .line 282
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    new-instance v1, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    invoke-direct {v1}, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;-><init>()V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
