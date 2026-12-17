.class Lorg/readium/sdk/android/launcher/NavigationTableActivity$2;
.super Ljava/lang/Object;
.source "NavigationTableActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/NavigationTableActivity;->initListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/NavigationTableActivity;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$2;->this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 144
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$2;->this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->finish()V

    return-void
.end method
