.class Lde/telekom/epub/ui/calc/CalcActivity$5;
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

    .line 149
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$5;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$5;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->historyMode:Z
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$200(Lde/telekom/epub/ui/calc/CalcActivity;)Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$5;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    const/4 v1, 0x1

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->setMode(Z)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcActivity;->access$300(Lde/telekom/epub/ui/calc/CalcActivity;Z)V

    .line 153
    :cond_e
    return-void
.end method
