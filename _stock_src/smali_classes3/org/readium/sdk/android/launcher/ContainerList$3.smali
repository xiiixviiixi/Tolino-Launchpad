.class Lorg/readium/sdk/android/launcher/ContainerList$3;
.super Ljava/lang/Object;
.source "ContainerList.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/ContainerList;Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$3;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/ContainerList$3;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lorg/readium/sdk/android/launcher/ContainerList$3;->val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 174
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$3;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList$3;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/ContainerList$3;->val$callback:Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;

    invoke-static {p1, v0, v1}, Lorg/readium/sdk/android/launcher/ContainerList;->access$200(Lorg/readium/sdk/android/launcher/ContainerList;Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    return-void
.end method
