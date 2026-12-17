.class public Lde/telekom/epub/ui/utils/ProgressChromeClient;
.super Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;
.source "ProgressChromeClient.java"


# instance fields
.field private final progressBar:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>(Landroid/widget/ProgressBar;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;-><init>()V

    .line 16
    iput-object p1, p0, Lde/telekom/epub/ui/utils/ProgressChromeClient;->progressBar:Landroid/widget/ProgressBar;

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    .line 38
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    .line 39
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/utils/ProgressChromeClient;->progressChanged(I)V

    return-void
.end method

.method public progressChanged(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 21
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "progressChanged( %s )"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 22
    iget-object v0, p0, Lde/telekom/epub/ui/utils/ProgressChromeClient;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    const/16 v1, 0x64

    if-ne p1, v1, :cond_0

    const/16 p1, 0x8

    .line 24
    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void

    .line 28
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 29
    iget-object v0, p0, Lde/telekom/epub/ui/utils/ProgressChromeClient;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 30
    iget-object v0, p0, Lde/telekom/epub/ui/utils/ProgressChromeClient;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    return-void
.end method
