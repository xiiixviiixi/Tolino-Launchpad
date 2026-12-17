.class Lorg/readium/sdk/android/launcher/ContainerList$1$1;
.super Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;
.source "ContainerList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/ContainerList$1;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/readium/sdk/android/launcher/ContainerList$1;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/ContainerList$1;Landroid/content/Intent;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$1$1;->this$1:Lorg/readium/sdk/android/launcher/ContainerList$1;

    iget-object p1, p1, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;-><init>(Lorg/readium/sdk/android/launcher/ContainerList;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public once()V
    .locals 2

    .line 125
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList$1$1;->this$1:Lorg/readium/sdk/android/launcher/ContainerList$1;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/ContainerList$1$1;->m_intent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/launcher/ContainerList;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
