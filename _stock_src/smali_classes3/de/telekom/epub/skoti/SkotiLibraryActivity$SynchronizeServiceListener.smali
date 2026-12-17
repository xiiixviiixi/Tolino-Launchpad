.class Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;
.super Ljava/lang/Object;
.source "SkotiLibraryActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/skoti/SkotiLibraryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SynchronizeServiceListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;Lde/telekom/epub/skoti/SkotiLibraryActivity$1;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onCallFailed$0$SkotiLibraryActivity$SynchronizeServiceListener(Ljava/lang/Throwable;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 95
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-static {v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->access$000(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    .line 96
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->access$200(Lde/telekom/epub/skoti/SkotiLibraryActivity;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$onCallFinished$1$SkotiLibraryActivity$SynchronizeServiceListener()V
    .locals 1

    .line 104
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-static {v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->access$000(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    .line 105
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 106
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-static {v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->access$100(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    .line 107
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-static {v0}, Lde/telekom/epub/skoti/utils/SkotiUi;->createAutoCloseSyncDialog(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 92
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$1mawhXH-rpCxigeV0chpMV7gD4Y;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$1mawhXH-rpCxigeV0chpMV7gD4Y;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 103
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/skoti/SkotiLibraryActivity;

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$HZJCgC3tUHBPRrRlJ_DoTEvLsIg;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$HZJCgC3tUHBPRrRlJ_DoTEvLsIg;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
