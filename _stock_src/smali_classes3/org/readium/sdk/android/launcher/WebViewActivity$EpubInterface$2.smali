.class Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->onReaderInitialized()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;)V
    .locals 0

    .line 729
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 732
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$700(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v1, v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$300(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v1

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v2, v2, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v2}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$600(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    move-result-object v2

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v3, v3, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    .line 733
    invoke-static {v3}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$500(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v3

    .line 732
    invoke-virtual {v0, v1, v2, v3}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openBook(Lorg/readium/sdk/android/Package;Lorg/readium/sdk/android/launcher/model/ViewerSettings;Lorg/readium/sdk/android/launcher/model/OpenPageRequest;)V

    return-void
.end method
