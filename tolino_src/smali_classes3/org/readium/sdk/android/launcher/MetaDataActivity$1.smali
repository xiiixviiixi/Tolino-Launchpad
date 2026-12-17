.class Lorg/readium/sdk/android/launcher/MetaDataActivity$1;
.super Ljava/lang/Object;
.source "MetaDataActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/MetaDataActivity;->initListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/MetaDataActivity;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/MetaDataActivity;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity$1;->this$0:Lorg/readium/sdk/android/launcher/MetaDataActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 84
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity$1;->this$0:Lorg/readium/sdk/android/launcher/MetaDataActivity;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->finish()V

    return-void
.end method
