.class public abstract Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;
.super Ljava/lang/Object;
.source "ContainerList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/android/launcher/ContainerList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x404
    name = "SdkErrorHandlerMessagesCompleted"
.end annotation


# instance fields
.field m_intent:Landroid/content/Intent;

.field final synthetic this$0:Lorg/readium/sdk/android/launcher/ContainerList;


# direct methods
.method public constructor <init>(Lorg/readium/sdk/android/launcher/ContainerList;Landroid/content/Intent;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 59
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->m_intent:Landroid/content/Intent;

    .line 61
    iput-object p2, p0, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->m_intent:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public done()V
    .locals 1

    .line 64
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->m_intent:Landroid/content/Intent;

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->once()V

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->m_intent:Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method public abstract once()V
.end method
