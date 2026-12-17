.class Lde/telekom/epub/debug/fragments/OptionPage3$3;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3;->initLogger(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$viewGroup:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage3;Landroid/view/ViewGroup;Landroid/content/Context;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$viewGroup:Landroid/view/ViewGroup;

    iput-object p3, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 105
    :try_start_0
    invoke-static {}, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->endLog()V

    .line 106
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$viewGroup:Landroid/view/ViewGroup;

    const v0, 0x7f0801f7

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 107
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    .line 108
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$context:Landroid/content/Context;

    const-string v0, "WRONG ID - try again"

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 109
    :cond_0
    invoke-static {}, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->getNewestLogPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 110
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$context:Landroid/content/Context;

    const-string v0, "NO LOGS FOUND"

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 112
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3$3;Landroid/widget/EditText;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 135
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 138
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
