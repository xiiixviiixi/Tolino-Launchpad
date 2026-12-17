.class Lde/telekom/epub/debug/fragments/OptionPage3$5;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3;->initLastCrashUploader(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage3;Landroid/widget/EditText;Landroid/content/Context;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 171
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 172
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    .line 173
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->val$context:Landroid/content/Context;

    const-string v0, "ID MANDATORY"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 175
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->LAST_CRASH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 176
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/debug/fragments/OptionPage3$5$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3$5$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3$5;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 199
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 201
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$5;->val$context:Landroid/content/Context;

    const-string v0, "No lastcrash file found"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
