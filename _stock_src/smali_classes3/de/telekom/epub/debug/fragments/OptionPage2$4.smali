.class Lde/telekom/epub/debug/fragments/OptionPage2$4;
.super Ljava/lang/Object;
.source "OptionPage2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage2;->onClickInstallApk(Landroid/widget/Button;Landroid/widget/TextView;)Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

.field final synthetic val$installApkButton:Landroid/widget/Button;

.field final synthetic val$selectApkPath:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage2;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$installApkButton:Landroid/widget/Button;

    iput-object p3, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$selectApkPath:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 118
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$installApkButton:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$selectApkPath:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 120
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$selectApkPath:Landroid/widget/TextView;

    const-string v1, "[*on hold music*] Please wait while we are breaking your device..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$installApkButton:Landroid/widget/Button;

    const-string v1, "Installing..."

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 122
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

    invoke-static {v0, p1}, Lde/telekom/epub/debug/fragments/OptionPage2;->access$000(Lde/telekom/epub/debug/fragments/OptionPage2;Ljava/lang/String;)V

    .line 123
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage2$4;)V

    const-wide/16 v1, 0x2710

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
