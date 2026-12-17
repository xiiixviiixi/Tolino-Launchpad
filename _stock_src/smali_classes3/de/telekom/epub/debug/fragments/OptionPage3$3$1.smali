.class Lde/telekom/epub/debug/fragments/OptionPage3$3$1;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/debug/fragments/OptionPage3$3;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage3$3;Landroid/widget/EditText;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage3$3;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 116
    :try_start_0
    new-instance v0, Lde/telekom/epub/utils/GoogleDriveUtil;

    invoke-direct {v0}, Lde/telekom/epub/utils/GoogleDriveUtil;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;->val$et:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->getNewestLogPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/utils/GoogleDriveUtil;->uploadFileToIdInDrive(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage3$3;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/debug/fragments/OptionPage3$3$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$3$1$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3$3$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 124
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage3$3;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/debug/fragments/OptionPage3$3$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$3$1$2;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3$3$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 132
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
