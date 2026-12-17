.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SynchronizeMetadataListener"
.end annotation


# instance fields
.field private final actionIdentifier:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V
    .locals 0

    .line 457
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 458
    iput-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->actionIdentifier:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;)Ljava/lang/String;
    .locals 0

    .line 453
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->actionIdentifier:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 463
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 464
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$1;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 474
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
