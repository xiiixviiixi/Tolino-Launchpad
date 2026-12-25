.class Lde/telekom/epub/ui/calc/CalcActivity$8;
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

    .line 222
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 225
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$200(Lde/telekom/epub/ui/calc/CalcActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 226
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->pageCount()I
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$900(Lde/telekom/epub/ui/calc/CalcActivity;)I

    move-result v0

    .line 227
    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I
    invoke-static {v1}, Lde/telekom/epub/ui/calc/CalcActivity;->access$700(Lde/telekom/epub/ui/calc/CalcActivity;)I

    move-result v1

    add-int/lit8 v0, v0, -0x1

    if-lt v1, v0, :cond_1a

    return-void

    .line 228
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # operator++ for: Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$708(Lde/telekom/epub/ui/calc/CalcActivity;)I

    .line 229
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/calc/CalcActivity;->confirmClear:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcActivity;->access$402(Lde/telekom/epub/ui/calc/CalcActivity;Z)Z

    .line 230
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->updateClearButton()V
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$500(Lde/telekom/epub/ui/calc/CalcActivity;)V

    .line 231
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->renderHistory()V
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$800(Lde/telekom/epub/ui/calc/CalcActivity;)V

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "history page "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity$8;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->histPage:I
    invoke-static {v1}, Lde/telekom/epub/ui/calc/CalcActivity;->access$700(Lde/telekom/epub/ui/calc/CalcActivity;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CALC"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    return-void
.end method
