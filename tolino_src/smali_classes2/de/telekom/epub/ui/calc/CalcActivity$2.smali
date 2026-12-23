.class Lde/telekom/epub/ui/calc/CalcActivity$2;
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

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$2;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$2;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/calc/CalcActivity;->finish()V

    .line 124
    return-void
.end method
