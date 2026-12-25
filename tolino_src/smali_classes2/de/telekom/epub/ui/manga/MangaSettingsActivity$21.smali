.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->ensureBridge()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 860
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$app:Landroid/content/Context;

    iput p3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 863
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->repairSettings(Landroid/content/Context;)Z

    move-result v0

    .line 864
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$app:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuBridge;->repairSources(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v0, 0x1

    .line 865
    :cond_f
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v1

    .line 866
    if-eqz v0, :cond_2d

    if-eqz v1, :cond_2d

    .line 867
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$1;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 874
    const-wide/16 v0, 0x4b0

    :try_start_27
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    .line 876
    goto :goto_2c

    .line 875
    :catchall_2b
    move-exception v0

    .line 877
    :goto_2c
    const/4 v1, 0x0

    .line 879
    :cond_2d
    if-nez v1, :cond_6c

    .line 880
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$2;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 890
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x7530

    add-long/2addr v2, v4

    .line 891
    :goto_44
    if-nez v1, :cond_6c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_6c

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->val$gen:I

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v4

    if-ne v0, v4, :cond_6c

    .line 892
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-gez v0, :cond_6c

    .line 894
    const-wide/16 v0, 0x1c2

    :try_start_62
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_65
    .catchall {:try_start_62 .. :try_end_65} :catchall_66

    .line 896
    goto :goto_67

    .line 895
    :catchall_66
    move-exception v0

    .line 897
    :goto_67
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v1

    goto :goto_44

    .line 900
    :cond_6c
    nop

    .line 901
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21$3;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 920
    return-void
.end method
