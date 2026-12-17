.class Lorg/readium/sdk/android/launcher/ContainerList$4;
.super Ljava/lang/Object;
.source "ContainerList.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/ContainerList;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$4;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 183
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
