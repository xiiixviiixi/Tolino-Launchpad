.class Lorg/readium/sdk/android/launcher/BookDataActivity$1;
.super Ljava/lang/Object;
.source "BookDataActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/BookDataActivity;->popSdkErrorHandlerMessage(Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

.field final synthetic val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/BookDataActivity;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$1;->this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$1;->val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 74
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$1;->this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->access$002(Lorg/readium/sdk/android/launcher/BookDataActivity;Ljava/util/Stack;)Ljava/util/Stack;

    .line 75
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$1;->val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->done()V

    return-void
.end method
