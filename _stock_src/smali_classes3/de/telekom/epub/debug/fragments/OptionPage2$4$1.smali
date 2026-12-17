.class Lde/telekom/epub/debug/fragments/OptionPage2$4$1;
.super Ljava/lang/Object;
.source "OptionPage2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage2$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage2$4;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 126
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$selectApkPath:Landroid/widget/TextView;

    const-string v1, "Well, that did not work! Wrong apk?"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$installApkButton:Landroid/widget/Button;

    const-string v1, "Install"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 128
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$installApkButton:Landroid/widget/Button;

    iget-object v1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;

    iget-object v1, v1, Lde/telekom/epub/debug/fragments/OptionPage2$4;->this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

    iget-object v2, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;

    iget-object v2, v2, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$installApkButton:Landroid/widget/Button;

    iget-object v3, p0, Lde/telekom/epub/debug/fragments/OptionPage2$4$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage2$4;

    iget-object v3, v3, Lde/telekom/epub/debug/fragments/OptionPage2$4;->val$selectApkPath:Landroid/widget/TextView;

    invoke-static {v1, v2, v3}, Lde/telekom/epub/debug/fragments/OptionPage2;->access$100(Lde/telekom/epub/debug/fragments/OptionPage2;Landroid/widget/Button;Landroid/widget/TextView;)Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
