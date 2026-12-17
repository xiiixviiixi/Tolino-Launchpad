.class Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;
.super Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;
.source "ShopSelectionWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ShopSelectionWebViewClient"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-direct {p0}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$1;)V
    .locals 0

    .line 125
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 129
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 130
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 131
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->hideProgressDialog()V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    const-string v0, "epublishing://resellerChangeFinishFactoryReset"

    .line 137
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_2

    .line 139
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    .line 143
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_0

    invoke-static {}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->access$200()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 144
    invoke-static {}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->access$200()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, ""

    .line 147
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object p3

    invoke-static {}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->access$300()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lde/telekom/epub/utils/ChecksumGenerator;->getSHA256Checksum(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 150
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {}, Landroid/app/ActivityManager;->isUserAMonkey()Z

    move-result p2

    if-nez p2, :cond_1

    .line 151
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 152
    invoke-virtual {p1}, Landroid/webkit/WebView;->clearView()V

    .line 153
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 154
    new-instance p1, Landroid/content/Intent;

    const-string p2, "com.android.internal.os.storage.FORMAT_AND_FACTORY_RESET"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 155
    new-instance p2, Landroid/content/ComponentName;

    const-string p3, "android"

    const-string v0, "com.android.internal.os.storage.ExternalStorageFormatter"

    invoke-direct {p2, p3, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 157
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 160
    :cond_1
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 161
    invoke-virtual {p1}, Landroid/webkit/WebView;->clearView()V

    .line 162
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 163
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->finish()V

    goto :goto_1

    :cond_2
    const-string v0, "epublishing://resellerCancel"

    .line 166
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 167
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 168
    invoke-virtual {p1}, Landroid/webkit/WebView;->clearView()V

    .line 169
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 170
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->finish()V

    goto :goto_1

    .line 172
    :cond_3
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :goto_1
    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 179
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.EINK_REFRESH"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 180
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->sendBroadcast(Landroid/content/Intent;)V

    const/4 p1, 0x0

    return-object p1
.end method
