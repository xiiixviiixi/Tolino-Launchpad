.class Lde/telekom/epub/ui/calc/CalcActivity$12;
.super Ljava/lang/Object;
.source "CalcActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/calc/CalcActivity;->renderHistory()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/calc/CalcActivity;

.field final synthetic val$e:Lde/telekom/epub/ui/calc/CalcStore$Entry;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/calc/CalcActivity;Lde/telekom/epub/ui/calc/CalcStore$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 531
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcActivity$12;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/calc/CalcActivity$12;->val$e:Lde/telekom/epub/ui/calc/CalcStore$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 534
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcActivity$12;->this$0:Lde/telekom/epub/ui/calc/CalcActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcActivity$12;->val$e:Lde/telekom/epub/ui/calc/CalcStore$Entry;

    # invokes: Lde/telekom/epub/ui/calc/CalcActivity;->openHistoryEntry(Lde/telekom/epub/ui/calc/CalcStore$Entry;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/calc/CalcActivity;->access$1300(Lde/telekom/epub/ui/calc/CalcActivity;Lde/telekom/epub/ui/calc/CalcStore$Entry;)V

    .line 535
    return-void
.end method
