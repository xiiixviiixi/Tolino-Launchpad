.class Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$4;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->onMediaOverlayStatusChanged(Ljava/lang/String;)V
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

    .line 776
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$4;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 779
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$4;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->invalidateOptionsMenu()V

    return-void
.end method
