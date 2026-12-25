.class Lde/telekom/epub/ui/calc/CalcActivity$9;
.super Landroid/content/BroadcastReceiver;
.source "CalcActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/calc/CalcActivity;->registerStatus()V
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

    .line 274
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$9;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 277
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$9;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcActivity;->access$1000(Lde/telekom/epub/ui/calc/CalcActivity;)V

    .line 278
    return-void
.end method
