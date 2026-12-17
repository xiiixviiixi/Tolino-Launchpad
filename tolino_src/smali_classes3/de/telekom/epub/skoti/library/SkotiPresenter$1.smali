.class Lde/telekom/epub/skoti/library/SkotiPresenter$1;
.super Ljava/lang/Object;
.source "SkotiPresenter.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/library/SkotiPresenter;->handleSuccessfulBookReturn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onCallFailed$0$SkotiPresenter$1(Ljava/lang/Throwable;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 103
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "skoti -> Library sync failed: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 104
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$100(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 105
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$200(Lde/telekom/epub/skoti/library/SkotiPresenter;Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$onCallFinished$1$SkotiPresenter$1()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> Library sync successful!"

    .line 112
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 113
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$100(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 114
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$000(Lde/telekom/epub/skoti/library/SkotiPresenter;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/skoti/utils/SkotiUi;->createAutoCloseReturnDialog(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 115
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->refreshSkotiLibrary()V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 102
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$000(Lde/telekom/epub/skoti/library/SkotiPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$-MIs-4UQrc0U2f1LbtPdXjUrzFE;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$-MIs-4UQrc0U2f1LbtPdXjUrzFE;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter$1;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 111
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$000(Lde/telekom/epub/skoti/library/SkotiPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$Ody51vhBCD1BWIKXC9y6J7gygFk;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$1$Ody51vhBCD1BWIKXC9y6J7gygFk;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
