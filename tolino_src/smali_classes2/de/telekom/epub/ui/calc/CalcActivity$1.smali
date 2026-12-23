.class Lde/telekom/epub/ui/calc/CalcActivity$1;
.super Ljava/lang/Object;
.source "CalcActivity.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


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

    .line 110
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$1;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 114
    iget-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$1;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->fitReadout()V
    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcActivity;->access$000(Lde/telekom/epub/ui/calc/CalcActivity;)V

    .line 115
    return-void
.end method
