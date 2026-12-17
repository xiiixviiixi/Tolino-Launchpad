.class Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DialogFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetworkSettingsButtonListener"
.end annotation


# instance fields
.field private final additionalAction:Landroid/content/DialogInterface$OnClickListener;

.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;->context:Landroid/content/Context;

    .line 190
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;->additionalAction:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 197
    :try_start_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 204
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;->context:Landroid/content/Context;

    const-class v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.intent.ACTION_WIFI_SETTINGS_CLOSE_ON_CONNECTION"

    .line 206
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 207
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;->context:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    const/16 v2, 0xa

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    const-string v0, "NetworkSettingsButtonListener"

    const-string v1, "start network settings with request for INTERNET_CONNECTION_REQUIERED_REQUEST_CODE"

    .line 208
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;->additionalAction:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_0

    .line 211
    invoke-interface {v0, p1, p2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void

    :catch_0
    move-exception p1

    const-string p2, "DialogFactory"

    const-string v0, "Dialog button has been pressed but the activity seems not to be available anymore. Fix this quick fix if you know a real solution."

    .line 199
    invoke-static {p2, v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
