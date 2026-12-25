.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/RakuBridge$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->startHelperDownload(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 730
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApkReady(Ljava/io/File;)V
    .registers 4

    .line 740
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_83

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_83

    .line 741
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2002(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 742
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 743
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 744
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 745
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 746
    const-string v1, "CHECK FOR UPDATE"

    goto :goto_47

    :cond_45
    const-string v1, "DOWNLOAD & INSTALL"

    .line 745
    :goto_47
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 748
    :cond_4a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_5d

    .line 749
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Tap INSTALL in the Android screen to finish.\nThen return here."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 751
    :cond_5d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 752
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->launchInstaller(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_82

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    .line 753
    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_82

    .line 754
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "Allow installation, then tap the helper button again."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 755
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 757
    :cond_82
    return-void

    .line 740
    :cond_83
    :goto_83
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .registers 5

    .line 761
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_48

    .line 762
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2002(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 763
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateHelperStatus()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 764
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 765
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Download failed:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 767
    :cond_42
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 768
    return-void

    .line 761
    :cond_48
    :goto_48
    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .registers 4

    .line 733
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_2a

    .line 734
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 735
    :cond_24
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 736
    return-void

    .line 733
    :cond_2a
    :goto_2a
    return-void
.end method
