.class Lorg/readium/sdk/android/launcher/WebViewActivity$2;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Lorg/readium/sdk/android/launcher/model/ReadiumJSApi$JSLoader;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/WebViewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/WebViewActivity;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$2;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadJS(Ljava/lang/String;)V
    .locals 1

    .line 271
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$2;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$100(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
