.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;)V
    .locals 0

    .line 474
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 477
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->access$2400(Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x10b36fcb

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v1, v2, :cond_2

    const v2, -0xe6fc787

    if-eq v1, v2, :cond_1

    const v2, 0xb41e22a

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "epublishing://search"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    goto :goto_1

    :cond_1
    const-string v1, "epublishing://library"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const-string v1, "epublishing://openbook"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_6

    if-eq v0, v4, :cond_5

    if-eq v0, v3, :cond_4

    .line 492
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2500(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    goto :goto_2

    .line 489
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2700(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    goto :goto_2

    .line 486
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2600(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    goto :goto_2

    .line 479
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 480
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$1200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {v0, v1, v2, v4}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startReader(Ljava/lang/String;Landroid/app/Activity;Z)V

    goto :goto_2

    .line 482
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener$2;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2500(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    :goto_2
    return-void
.end method
