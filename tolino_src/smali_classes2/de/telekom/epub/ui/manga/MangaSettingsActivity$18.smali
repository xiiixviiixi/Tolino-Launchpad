.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onHelperAction()V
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

    .line 695
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .registers 5

    .line 715
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_48

    .line 716
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2002(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 717
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateHelperStatus()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 718
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 719
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not check for updates:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    :cond_42
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 722
    return-void

    .line 715
    :cond_48
    :goto_48
    return-void
.end method

.method public onUpToDate()V
    .registers 4

    .line 704
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_52

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_52

    .line 705
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2002(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 706
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateHelperStatus()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 707
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 708
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nUp to date."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 710
    :cond_4c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 711
    return-void

    .line 704
    :cond_52
    :goto_52
    return-void
.end method

.method public onUpdateAvailable()V
    .registers 3

    .line 698
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_1b

    .line 699
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v1, "Update available. Downloading..."

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->startHelperDownload(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V

    .line 700
    return-void

    .line 698
    :cond_1b
    :goto_1b
    return-void
.end method
