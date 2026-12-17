.class Lde/telekom/epub/debug/fragments/OptionPage3$5$1;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/debug/fragments/OptionPage3$5;

.field final synthetic val$etText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage3$5;Ljava/lang/String;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage3$5;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5$1;->val$etText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 180
    :try_start_0
    new-instance v0, Lde/telekom/epub/utils/GoogleDriveUtil;

    invoke-direct {v0}, Lde/telekom/epub/utils/GoogleDriveUtil;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5$1;->val$etText:Ljava/lang/String;

    sget-object v2, Lde/telekom/epub/utils/CrashLogging;->LAST_CRASH:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/utils/GoogleDriveUtil;->uploadFileToIdInDrive(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage3$5;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->val$context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/debug/fragments/OptionPage3$5$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$5$1$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3$5$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 188
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage3$5;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->val$context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/debug/fragments/OptionPage3$5$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$5$1$2;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3$5$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 196
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
