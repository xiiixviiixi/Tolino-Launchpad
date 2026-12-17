.class Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;
.super Ljava/lang/Object;
.source "ClickBotDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->startClickerInternal(IIIJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

.field final synthetic val$amount:I

.field final synthetic val$delay:J

.field final synthetic val$x:I

.field final synthetic val$y:I


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;IIIJ)V
    .locals 0

    .line 116
    iput-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->this$0:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    iput p2, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$x:I

    iput p3, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$y:I

    iput p4, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$amount:I

    iput-wide p5, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$delay:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 119
    iget-object v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->this$0:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    iget v1, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$x:I

    iget v2, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$y:I

    invoke-static {v0, v1, v2}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->access$100(Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;II)V

    .line 120
    iget v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$amount:I

    add-int/lit8 v1, v0, -0x1

    if-lez v1, :cond_0

    .line 121
    iget-object v2, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->this$0:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    iget v3, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$x:I

    iget v4, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$y:I

    add-int/lit8 v5, v0, -0x1

    iget-wide v6, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->val$delay:J

    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->startClickerInternal(IIIJ)V

    goto :goto_0

    .line 123
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot$1;->this$0:Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->access$202(Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;Z)Z

    :goto_0
    return-void
.end method
