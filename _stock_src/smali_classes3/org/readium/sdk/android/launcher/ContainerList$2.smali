.class Lorg/readium/sdk/android/launcher/ContainerList$2;
.super Ljava/lang/Object;
.source "ContainerList.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/ContainerList;->popSdkErrorHandlerMessage(Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/ContainerList;

.field final synthetic val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/ContainerList;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$2;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/ContainerList$2;->val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 164
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$2;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/readium/sdk/android/launcher/ContainerList;->access$102(Lorg/readium/sdk/android/launcher/ContainerList;Ljava/util/Stack;)Ljava/util/Stack;

    .line 165
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$2;->val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->done()V

    return-void
.end method
