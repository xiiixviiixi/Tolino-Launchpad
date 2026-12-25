.class Lde/telekom/epub/ui/hardcover/HardcoverAccount$2$1;
.super Ljava/lang/Object;
.source "HardcoverAccount.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2$1;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2$1;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->wire(Landroid/app/Activity;)V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2$1;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;->val$activity:Landroid/app/Activity;

    const/4 v1, 0x1

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverAccount;->maybeSync(Landroid/content/Context;Z)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->access$100(Landroid/content/Context;Z)V

    .line 68
    return-void
.end method
