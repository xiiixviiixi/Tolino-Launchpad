.class Lde/telekom/epub/debug/fragments/OptionPage3$3$1$2;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3$3$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/debug/fragments/OptionPage3$3$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage3$3$1;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1$2;->this$2:Lde/telekom/epub/debug/fragments/OptionPage3$3$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 127
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1$2;->this$2:Lde/telekom/epub/debug/fragments/OptionPage3$3$1;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage3$3$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage3$3;

    iget-object v0, v0, Lde/telekom/epub/debug/fragments/OptionPage3$3;->val$context:Landroid/content/Context;

    const-string v1, "Failed :("

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
