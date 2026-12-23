.class Lde/telekom/epub/ui/calc/CalcActivity$6;
.super Ljava/lang/Object;
.source "CalcActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/calc/CalcActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/calc/CalcActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/calc/CalcActivity;)V
    .registers 2

    .line 184
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$200(Lde/telekom/epub/ui/calc/CalcActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 188
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$400(Lde/telekom/epub/ui/calc/CalcActivity;)Z

    move-result v0

    const-string v1, "TOLINO_CALC"

    if-nez v0, :cond_24

    .line 189
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    const/4 v2, 0x1

    # setter for: Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->access$402(Lde/telekom/epub/ui/calc/CalcActivity;Z)Z

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->updateClearButton()V
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$500(Lde/telekom/epub/ui/calc/CalcActivity;)V

    .line 191
    const-string v0, "clear confirm"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    return-void

    .line 194
    :cond_24
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    const/4 v2, 0x0

    # setter for: Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->access$402(Lde/telekom/epub/ui/calc/CalcActivity;Z)Z

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->history:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$600(Lde/telekom/epub/ui/calc/CalcActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # setter for: Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I
    invoke-static {v0, v2}, Lde/telekom/epub/ui/calc/CalcActivity;->access$702(Lde/telekom/epub/ui/calc/CalcActivity;I)I

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcStore;->clearHistory(Landroid/content/Context;)V

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->updateClearButton()V
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$500(Lde/telekom/epub/ui/calc/CalcActivity;)V

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$6;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->renderHistory()V
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$800(Lde/telekom/epub/ui/calc/CalcActivity;)V

    .line 200
    const-string v0, "history cleared"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    return-void
.end method
