.class Lorg/readium/sdk/android/launcher/MainActivity$1;
.super Landroid/os/Handler;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/android/launcher/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/MainActivity;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/MainActivity;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/MainActivity$1;->this$0:Lorg/readium/sdk/android/launcher/MainActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 41
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/MainActivity$1;->this$0:Lorg/readium/sdk/android/launcher/MainActivity;

    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 45
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/MainActivity$1;->this$0:Lorg/readium/sdk/android/launcher/MainActivity;

    invoke-virtual {v1, v0}, Lorg/readium/sdk/android/launcher/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 46
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/MainActivity$1;->this$0:Lorg/readium/sdk/android/launcher/MainActivity;

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/MainActivity;->finish()V

    .line 49
    :goto_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void
.end method
