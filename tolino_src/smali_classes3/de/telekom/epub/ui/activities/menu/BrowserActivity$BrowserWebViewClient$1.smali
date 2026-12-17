.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$1;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;)V
    .locals 0

    .line 557
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 557
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
