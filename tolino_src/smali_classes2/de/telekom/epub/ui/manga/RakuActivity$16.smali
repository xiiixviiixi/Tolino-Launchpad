.class Lde/telekom/epub/ui/manga/RakuActivity$16;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/RakuBridge$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->startInstallFlow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 2

    .line 548
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApkReady(Ljava/io/File;)V
    .registers 4

    .line 557
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 558
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1702(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z

    .line 559
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 560
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 561
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "INSTALL HELPER"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 563
    :cond_2c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3f

    .line 564
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Tap INSTALL in the Android screen to finish.\n\nThen return here. Discover starts by itself."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    :cond_3f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->launchInstaller(Landroid/app/Activity;Ljava/io/File;)Z

    .line 568
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .registers 5

    .line 572
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 573
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1702(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z

    .line 574
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 575
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 576
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "INSTALL HELPER"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    :cond_2c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_50

    .line 579
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Install failed:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 581
    :cond_50
    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .registers 3

    .line 551
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 552
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$16;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 553
    :cond_1a
    return-void
.end method
