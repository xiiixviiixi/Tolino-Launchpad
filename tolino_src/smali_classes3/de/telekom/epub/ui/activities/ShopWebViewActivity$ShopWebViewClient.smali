.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;
.super Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;
.source "ShopWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ShopWebViewClient"
.end annotation


# instance fields
.field private errorCount:I

.field private lastUrlLoadedWithError:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;-><init>()V

    const/4 p1, 0x0

    .line 228
    iput p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->errorCount:I

    const-string p1, ""

    .line 229
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;)V
    .locals 0

    .line 226
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    return-void
.end method

.method private handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v2, 0x1

    aput-object p2, v0, v2

    const-string v3, "handleSpecialUrl( %s, %s )"

    .line 238
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->stopLoading()V

    const-string v0, "epublishing://openbook"

    .line 241
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 246
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "deliverableid"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 247
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1202(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_0

    :cond_0
    const-string v0, "epublishing://search"

    .line 249
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 250
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 253
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "q"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 254
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1302(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_0

    :cond_1
    const-string v0, "epublishing://requestauth"

    .line 256
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 257
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 260
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "targeturl"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 261
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$402(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    .line 262
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "handleSpecialUrl() urlToCallAfterReStart = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 264
    :cond_2
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "loginfailureurl"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 265
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1402(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_3
    const-string v0, "epublishing://openextract"

    .line 268
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 269
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 272
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "extractdownloadurl"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "extractcoverurl"

    .line 273
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "extractdeliverableid"

    .line 274
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "extractpurchaseurl"

    .line 275
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 276
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1502(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1602(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 278
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1702(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1802(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_4
    return-void

    .line 285
    :cond_5
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1900(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "doUpdateVisitedHistory begin"

    .line 233
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 234
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V

    return-void
.end method

.method public onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onFormResubmission begin"

    .line 290
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 291
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string v1, "onLoadResource begin %s"

    .line 296
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 297
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .line 305
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 306
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2002(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    .line 311
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$700(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$700(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 312
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$700(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 314
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Landroid/webkit/WebView;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 p1, 0x1

    new-array v0, p1, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string v2, "onPageFinished: %s"

    .line 317
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p1, p1, [Ljava/lang/Object;

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2300(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/utils/TolinoCookieManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lde/telekom/epub/utils/TolinoCookieManager;->getCookieForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "cookie %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 319
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$900(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 4

    .line 327
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Z

    move-result v0

    if-nez v0, :cond_6

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v3, "onPageStarted: %s"

    .line 328
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v0, [Ljava/lang/Object;

    .line 329
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2300(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/utils/TolinoCookieManager;

    move-result-object v3

    invoke-virtual {v3, p2}, Lde/telekom/epub/utils/TolinoCookieManager;->getCookieForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v3, "cookie %s"

    invoke-static {v3, v1}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v1, "epublishing://openbook"

    .line 332
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 333
    invoke-direct {p0, p2, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v1, "epublishing://library"

    .line 335
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 336
    invoke-direct {p0, p2, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v1, "epublishing://search"

    .line 338
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 339
    invoke-direct {p0, p2, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v1, "epublishing://requestauth"

    .line 341
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 342
    invoke-direct {p0, p2, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    const-string v1, "epublishing://openextract"

    .line 344
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 345
    invoke-direct {p0, p2, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    const-string v1, "epublishing://closeshop"

    .line 347
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 p2, 0x8

    .line 348
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 349
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->finish()V

    return-void

    .line 352
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1, p2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$402(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    .line 353
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "onPageStarted() urlToCallAfterReStart = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 354
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :cond_6
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 364
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x1

    new-array v0, p3, [Ljava/lang/Object;

    .line 365
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onReceivedError, errorCode = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, -0x6

    if-eq p2, v0, :cond_0

    const/4 v0, -0x7

    if-eq p2, v0, :cond_0

    .line 367
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result p2

    if-nez p2, :cond_3

    .line 368
    :cond_0
    iget p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->errorCount:I

    if-ge p2, p3, :cond_2

    if-nez p2, :cond_1

    .line 370
    iput-object p4, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    .line 372
    :cond_1
    iget p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->errorCount:I

    add-int/2addr p1, p3

    iput p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->errorCount:I

    .line 373
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1, p4}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$402(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    new-array p1, p3, [Ljava/lang/Object;

    .line 374
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v2

    const-string p2, "onReceivedError() urlToCallAfterReStart = %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 375
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v2

    .line 376
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const/4 v3, 0x0

    new-instance v4, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;

    .line 377
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, v0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V

    const/4 v5, 0x1

    const/4 v6, 0x1

    move v1, v2

    .line 376
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    goto :goto_0

    .line 379
    :cond_2
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 380
    iput v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->errorCount:I

    const-string p2, ""

    .line 381
    iput-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    .line 382
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    :cond_3
    :goto_0
    return-void
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onReceivedHtttpAuthRequest begin"

    .line 390
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 391
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 2

    const-string p1, "%"

    const/4 v0, 0x5

    :goto_0
    if-ltz v0, :cond_1

    .line 399
    invoke-virtual {p3, v0}, Landroid/net/http/SslError;->hasError(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 400
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "1"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 402
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "0"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "ssl error: %s = %s"

    .line 405
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 406
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result p1

    if-nez p1, :cond_2

    .line 407
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    goto :goto_2

    .line 409
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3

    .line 410
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p3}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->sslErrorToString(Landroid/net/http/SslError;)I

    move-result v0

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const v0, 0x7f0e05b2

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 411
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (URL: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 412
    new-instance p2, Ljavax/net/ssl/SSLException;

    invoke-direct {p2, p1}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    new-instance p3, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient$1;

    invoke-direct {p3, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient$1;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;)V

    invoke-static {p2, p1, p3}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 418
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_3
    :goto_2
    return-void
.end method

.method public shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "shouldOverrideKeyEvent begin"

    .line 425
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 426
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v3, "shouldOverrideUrlLoading with url: %s"

    .line 431
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 432
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1, p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->canHandleUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return v2

    :cond_0
    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "load url explicit with header"

    .line 435
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 436
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1, p2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$600(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    return v0
.end method
