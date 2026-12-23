.class Lde/telekom/epub/ui/calc/CalcActivity$3;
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

    .line 127
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$3;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 130
    const-string v0, "TOLINO_CALC"

    const-string v1, "refresh button"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$3;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # getter for: Lde/telekom/epub/ui/calc/CalcActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->access$100(Lde/telekom/epub/ui/calc/CalcActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcEink;->fullRefresh(Landroid/view/View;Z)V

    .line 132
    return-void
.end method
