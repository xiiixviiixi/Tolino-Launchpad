.class Lde/telekom/epub/debug/RefreshTestActivity$1;
.super Ljava/lang/Object;
.source "RefreshTestActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/RefreshTestActivity;->runTest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/RefreshTestActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/RefreshTestActivity;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$1;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 118
    iget-object v0, p0, Lde/telekom/epub/debug/RefreshTestActivity$1;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const v1, 0x7f08052a

    invoke-virtual {v0, v1}, Lde/telekom/epub/debug/RefreshTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 119
    invoke-virtual {v0}, Landroid/view/View;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 120
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v2

    .line 121
    invoke-virtual {v0}, Landroid/view/View;->getY()F

    move-result v0

    float-to-int v0, v0

    .line 122
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v3

    .line 123
    :goto_0
    iget-object v4, p0, Lde/telekom/epub/debug/RefreshTestActivity$1;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    invoke-static {v4}, Lde/telekom/epub/debug/RefreshTestActivity;->access$200(Lde/telekom/epub/debug/RefreshTestActivity;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 124
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    sub-int v5, v2, v1

    .line 125
    invoke-virtual {v4, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    add-int/2addr v5, v1

    sub-int v6, v3, v0

    .line 126
    invoke-virtual {v4, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    add-int/2addr v4, v0

    .line 127
    iget-object v6, p0, Lde/telekom/epub/debug/RefreshTestActivity$1;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    invoke-static {v6}, Lde/telekom/epub/debug/RefreshTestActivity;->access$300(Lde/telekom/epub/debug/RefreshTestActivity;)Landroid/view/View;

    move-result-object v6

    int-to-float v5, v5

    invoke-virtual {v6, v5}, Landroid/view/View;->setX(F)V

    .line 128
    iget-object v5, p0, Lde/telekom/epub/debug/RefreshTestActivity$1;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    invoke-static {v5}, Lde/telekom/epub/debug/RefreshTestActivity;->access$300(Lde/telekom/epub/debug/RefreshTestActivity;)Landroid/view/View;

    move-result-object v5

    int-to-float v4, v4

    invoke-virtual {v5, v4}, Landroid/view/View;->setY(F)V

    const-wide/16 v4, 0x12c

    .line 130
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 132
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_0
    return-void
.end method
